const std = @import("std");
const Env = @import("env.zig").Env;
const Object = @import("types.zig").Object;
const ID = @import("types.zig").ID;
const Text = @import("types.zig").Text;
const Error = @import("types.zig").Error;
// Each slot lives in a comptime specialization. Only the winner registers it
// for teardown. Never hold a lock across JNI calls (class init can re-enter).
pub fn Slot(comptime T: type) type {
    return struct {
        const Self = @This();
        var head: std.atomic.Value(?*Self) = .init(null);
        value: std.atomic.Value(?T) = .init(null),
        next: ?*Self = null,

        fn publish(self: *Self, candidate: T) ?T {
            if (self.value.cmpxchgStrong(null, candidate, .acq_rel, .acquire)) |winner|
                return winner.?;
            // Only clearCache traverses this list, after all callers have stopped.
            self.next = head.swap(self, .acq_rel);
            return null;
        }

        fn clear(env: *Env) void {
            var cursor = head.swap(null, .acq_rel);
            while (cursor) |s| {
                cursor = s.next;
                const old = s.value.swap(null, .acq_rel).?;
                if (T == Object) env.deleteGlobalRef(old);
            }
        }
    };
}

/// Call only with all binding calls stopped, using the same JVM that populated
/// the cache. Do this before unloading the library or changing class loaders.
pub fn clearCache(env: *Env) void {
    Slot(ID).clear(env);
    Slot(Object).clear(env);
}

pub fn ClassCache(comptime Owner: type) type {
    return struct {
        var slot: Slot(Object) = .{};

        pub fn get(env: *Env) Error!Object {
            try env.check();
            if (slot.value.load(.acquire)) |cls| return cls;
            const local = try env.findClass(Owner.jni_name);
            defer env.deleteLocalRef(local);
            const global = try env.newGlobalRef(local);
            if (slot.publish(global)) |winner| {
                env.deleteGlobalRef(global);
                return winner;
            }
            return global;
        }
    };
}

pub fn cachedID(env: *Env, slot: *Slot(ID), comptime lookup: []const u8, cls: Object, name: Text, desc: Text) Error!ID {
    if (slot.value.load(.acquire)) |id| return id;
    const result = @field(env.functions.*, lookup)(env, cls, name.ptr, desc.ptr);
    try env.check();
    const id = result orelse return error.LookupFailed;
    return slot.publish(id) orelse id;
}

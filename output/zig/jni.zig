//! JNI runtime for androidmeta. JNIEnv belongs to the current thread.
//! On JavaException the throwable remains pending for the Java caller.
const std = @import("std");
const adapters = @import("arity.zig");

pub const Object = *opaque {};
pub const ID = *opaque {};
pub const Error = error{ JavaException, LookupFailed, AllocationFailed };
const Text = [:0]const u8;
pub const Api = struct {
    since: ?u32,
    deprecated: ?u32 = null,
    removed: ?u32 = null,
    sdks: []const struct { id: u32, version: u32 } = &.{},
};

pub const Value = extern union {
    z: u8,
    b: i8,
    c: u16,
    s: i16,
    i: i32,
    j: i64,
    f: f32,
    d: f64,
    l: ?Object,
};

// JNI specification, JNIEnv function table. Only the A variants are used.
pub const Env = extern struct {
    functions: [*]const *const anyopaque,

    fn slot(env: *Env, comptime index: usize, comptime F: type) *const F {
        return @ptrCast(@alignCast(env.functions[index]));
    }

    pub fn exceptionCheck(env: *Env) bool {
        return env.slot(228, fn (*Env) callconv(.c) u8)(env) != 0;
    }

    pub fn exceptionClear(env: *Env) void {
        env.slot(17, fn (*Env) callconv(.c) void)(env);
    }

    fn check(env: *Env) Error!void {
        if (env.exceptionCheck()) return error.JavaException;
    }

    fn newGlobalRef(env: *Env, obj: Object) Error!Object {
        const result = env.slot(21, fn (*Env, Object) callconv(.c) ?Object)(env, obj);
        try env.check();
        return result orelse error.AllocationFailed;
    }

    fn deleteGlobalRef(env: *Env, obj: Object) void {
        env.slot(22, fn (*Env, Object) callconv(.c) void)(env, obj);
    }

    pub fn deleteLocalRef(env: *Env, obj: ?Object) void {
        env.slot(23, fn (*Env, ?Object) callconv(.c) void)(env, obj);
    }

    /// Returns a local class reference. Use slash-separated JVM names.
    pub fn findClass(env: *Env, name: Text) Error!Object {
        try env.check();
        const result = env.slot(6, fn (*Env, [*:0]const u8) callconv(.c) ?Object)(env, name.ptr);
        try env.check();
        return result orelse error.LookupFailed;
    }

    /// Caller owns the returned local reference. Input uses JNI modified UTF-8.
    pub fn newStringUTF(env: *Env, text: Text) Error!Object {
        try env.check();
        const result = env.slot(167, fn (*Env, [*:0]const u8) callconv(.c) ?Object)(env, text.ptr);
        try env.check();
        return result orelse error.AllocationFailed;
    }

    fn lookup(env: *Env, comptime index: usize, cls: Object, name: Text, desc: Text) Error!ID {
        const result = env.slot(index, fn (*Env, Object, [*:0]const u8, [*:0]const u8) callconv(.c) ?ID)(env, cls, name.ptr, desc.ptr);
        try env.check();
        return result orelse error.LookupFailed;
    }
};

// Each slot lives in a comptime specialization. Only the winner registers it
// for teardown. Never hold a lock across JNI calls (class init can re-enter).
fn Slot(comptime T: type) type {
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

fn ClassCache(comptime Owner: type) type {
    return struct {
        var slot: Slot(Object) = .{};

        fn get(env: *Env) Error!Object {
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

fn cachedID(env: *Env, slot: *Slot(ID), comptime index: usize, cls: Object, name: Text, desc: Text) Error!ID {
    if (slot.value.load(.acquire)) |id| return id;
    const id = try env.lookup(index, cls, name, desc);
    return slot.publish(id) orelse id;
}

// The JNI table orders object, eight primitives, then void. Array references
// share the object ABI. Java booleans cross the C boundary as unsigned bytes.
const Kind = enum(usize) {
    object,
    boolean,
    byte,
    char,
    short,
    int,
    long,
    float,
    double,
    void,

    fn from(tag: u8) Kind {
        return switch (tag) {
            'L', '[' => .object,
            'Z' => .boolean,
            'B' => .byte,
            'C' => .char,
            'S' => .short,
            'I' => .int,
            'J' => .long,
            'F' => .float,
            'D' => .double,
            'V' => .void,
            else => @compileError("Invalid JNI descriptor"),
        };
    }

    fn Type(comptime k: Kind) type {
        return switch (k) {
            .object => ?Object,
            .boolean => bool,
            .byte => i8,
            .char => u16,
            .short => i16,
            .int => i32,
            .long => i64,
            .float => f32,
            .double => f64,
            .void => void,
        };
    }

    fn Abi(comptime k: Kind) type {
        return if (k == .boolean) u8 else k.Type();
    }

    fn pack(comptime k: Kind, x: k.Type()) Value {
        return switch (k) {
            .object => .{ .l = x },
            .boolean => .{ .z = @intFromBool(x) },
            .byte => .{ .b = x },
            .char => .{ .c = x },
            .short => .{ .s = x },
            .int => .{ .i = x },
            .long => .{ .j = x },
            .float => .{ .f = x },
            .double => .{ .d = x },
            .void => unreachable,
        };
    }
};

fn signature(comptime desc: Text) type {
    @setEvalBranchQuota(100000);
    var kinds: [255]Kind = undefined;
    var count: usize = 0;
    var i: usize = 1;
    while (desc[i] != ')') {
        kinds[count] = Kind.from(desc[i]);
        count += 1;
        while (desc[i] == '[') i += 1;
        if (desc[i] == 'L') while (desc[i] != ';') {
            i += 1;
        };
        i += 1;
    }
    const args = kinds[0..count].*;
    const ret = Kind.from(desc[i + 1]);
    return struct {
        const params = args;
        const result = ret;
    };
}

pub const Dispatch = enum { instance, static, constructor };

// Applications can opt into a compile-time policy without runtime overhead.
fn checkApi(comptime owner: Text, comptime name: Text, comptime desc: Text, comptime api: Api) void {
    const root = @import("root");
    if (@hasDecl(root, "androidApiCheck")) root.androidApiCheck(owner, name, desc, api);
}

fn Binding(comptime Owner: type, comptime name: Text, comptime desc: Text, comptime mode: Dispatch, comptime version: Api) type {
    const sig = signature(desc);
    const receiver = @intFromBool(mode == .instance);
    const ret = sig.result;
    return struct {
        var method_id: Slot(ID) = .{};
        pub const Context = *Env;
        pub const Result = Error!(if (mode == .constructor) Object else ret.Type());
        pub const arity = sig.params.len + receiver;

        pub fn Param(comptime i: usize) type {
            if (mode == .instance and i == 0) return Object;
            return sig.params[i - receiver].Type();
        }

        pub fn invoke(env: *Env, args: anytype) Result {
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &method_id, if (mode == .static) 113 else 33, cls, name, desc);
            var values: [sig.params.len]Value = undefined;
            inline for (sig.params, 0..) |kind, i| values[i] = kind.pack(args[i + receiver]);
            const target = if (mode == .instance) args[0] else cls;
            const slot_index = if (mode == .constructor) 30 else (if (mode == .static) @as(usize, 116) else 36) + 3 * @backingInt(ret);
            const R = if (mode == .constructor) ?Object else ret.Abi();
            const raw = env.slot(slot_index, fn (*Env, Object, ID, [*]const Value) callconv(.c) R)(env, target, id, &values);
            try env.check();
            if (mode == .constructor) return raw orelse error.AllocationFailed;
            if (ret == .boolean) return raw != 0;
            return raw;
        }
    };
}

pub fn method(comptime Owner: type, comptime name: Text, comptime desc: Text, comptime mode: Dispatch, comptime api: Api) @TypeOf(adapters.For(Binding(Owner, name, desc, mode, api)).call) {
    return adapters.For(Binding(Owner, name, desc, mode, api)).call;
}

pub fn field(comptime Owner: type, comptime name: Text, comptime desc: Text, comptime static: bool, comptime final: bool, comptime version: Api) type {
    const kind = Kind.from(desc[0]);
    const T = kind.Type();
    const Raw = kind.Abi();
    return struct {
        var field_id: Slot(ID) = .{};
        pub const api = version;
        pub const get = if (static) getStatic else getInstance;
        pub const set = if (final) @compileError("Cannot assign a final Java field") else if (static) setStatic else setInstance;

        fn getStatic(env: *Env) Error!T {
            return read(env, null);
        }
        fn getInstance(env: *Env, obj: Object) Error!T {
            return read(env, obj);
        }
        fn setStatic(env: *Env, x: T) Error!void {
            return write(env, null, x);
        }
        fn setInstance(env: *Env, obj: Object, x: T) Error!void {
            return write(env, obj, x);
        }

        fn read(env: *Env, obj: ?Object) Error!T {
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &field_id, if (static) 144 else 94, cls, name, desc);
            const index = (if (static) @as(usize, 145) else 95) + @backingInt(kind);
            const raw = env.slot(index, fn (*Env, Object, ID) callconv(.c) Raw)(env, obj orelse cls, id);
            try env.check();
            return if (kind == .boolean) raw != 0 else raw;
        }

        fn write(env: *Env, obj: ?Object, x: T) Error!void {
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &field_id, if (static) 144 else 94, cls, name, desc);
            const index = (if (static) @as(usize, 154) else 104) + @backingInt(kind);
            env.slot(index, fn (*Env, Object, ID, Raw) callconv(.c) void)(env, obj orelse cls, id, if (kind == .boolean) @intFromBool(x) else x);
            try env.check();
        }
    };
}

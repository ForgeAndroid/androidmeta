//! JNI runtime for androidmeta. JNIEnv belongs to the current thread.
//! On JavaException the throwable remains pending for the Java caller.
const std = @import("std");
const adapters = @import("arity.zig");

/// Raw JNI handle. The caller guarantees class compatibility and reference lifetime.
pub const Object = *opaque {};
pub const ID = *opaque {};
pub const Error = error{ JavaException, LookupFailed, AllocationFailed, ThrowFailed, InvalidCapacity };
const Text = [:0]const u8;
pub const Api = struct {
    since: ?u32,
    deprecated: ?u32 = null,
    removed: ?u32 = null,
    sdks: []const struct { id: u32, version: u32 } = &.{},
};

/// A borrowed handle has JNI pointer ABI. Its Java class exists only at comptime.
pub fn Ref(comptime Owner: type) type {
    return *opaque {
        pub const Class = Owner;
    };
}

/// Element is a class namespace, another Array, or a Zig Java primitive.
pub fn Array(comptime Element: type) type {
    return struct {
        pub const Ref = @import("jni.zig").Ref(@This());
        pub const component = Element;
        pub const jni_name = "[" ++ elementDescriptor(Element);
        pub const super = @import("android.zig").java.lang.Object;
        pub const interfaces = .{ @import("android.zig").java.lang.Cloneable, @import("android.zig").java.io.Serializable };
    };
}

fn elementDescriptor(comptime T: type) Text {
    return switch (T) {
        bool => "Z",
        i8 => "B",
        u16 => "C",
        i16 => "S",
        i32 => "I",
        i64 => "J",
        f32 => "F",
        f64 => "D",
        else => if (T.jni_name[0] == '[') T.jni_name else "L" ++ T.jni_name ++ ";",
    };
}

/// Java reference widening, including inherited interfaces and array covariance.
pub fn isAssignable(comptime From: type, comptime To: type) bool {
    if (From == To) return true;
    if (@typeInfo(From) != .@"struct" or @typeInfo(To) != .@"struct") return false;
    if (@hasDecl(From, "component") and @hasDecl(To, "component"))
        return isAssignable(From.component, To.component);
    if (@TypeOf(From.super) == type and isAssignable(From.super, To)) return true;
    inline for (From.interfaces) |iface| if (isAssignable(iface, To)) return true;
    return false;
}

fn refClass(comptime T: type) type {
    if (@typeInfo(T) == .pointer) {
        const P = @typeInfo(T).pointer.child;
        if (@typeInfo(P) == .@"opaque" and @hasDecl(P, "Class") and T == Ref(P.Class)) return P.Class;
    }
    @compileError("Expected a typed JNI reference, got " ++ @typeName(T));
}

fn checked(comptime Expected: type, obj: anytype) Object {
    if (@TypeOf(obj) == Object) return obj;
    comptime {
        const Actual = refClass(@TypeOf(obj));
        if (!isAssignable(Actual, Expected))
            @compileError("JNI expected " ++ @typeName(Expected) ++ ", got " ++ @typeName(Actual));
    }
    return @ptrCast(obj);
}

fn nullable(comptime Expected: type, obj: anytype) ?Object {
    if (@TypeOf(obj) == @TypeOf(null)) return null;
    if (@typeInfo(@TypeOf(obj)) == .optional) return checked(Expected, obj orelse return null);
    return checked(Expected, obj);
}

fn javaType(comptime desc: []const u8) type {
    if (desc[0] == '[') return Array(javaType(desc[1..]));
    if (desc[0] != 'L') return Kind.from(desc[0]).Type();
    const name = desc[1..std.mem.findScalar(u8, desc, ';').?];
    var pkg = @import("android.zig");
    if (std.mem.findScalar(u8, name, '/') == null) pkg = pkg._default;
    var parts = std.mem.splitScalar(u8, name, '/');
    if (std.mem.startsWith(u8, name, "android/")) _ = parts.next();
    while (parts.next()) |part| pkg = @field(pkg, part);
    return pkg;
}

fn resultType(comptime desc: []const u8) type {
    return if (Kind.from(desc[0]) == .object) ?javaType(desc).Ref else javaType(desc);
}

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

pub const version_1_6: i32 = 0x00010006;
pub const VmError = error{ VmFailure, UnsupportedVersion, OutOfMemory };

fn vmStatus(status: i32) VmError!void {
    return switch (status) {
        0 => {},
        -3 => error.UnsupportedVersion,
        -4 => error.OutOfMemory,
        else => error.VmFailure,
    };
}

/// Borrowed VM handle shared across threads. An Env belongs to one thread only.
pub const JavaVM = extern struct {
    functions: [*]const *const anyopaque,

    fn slot(vm: *JavaVM, comptime index: usize, comptime F: type) *const F {
        return @ptrCast(@alignCast(vm.functions[index]));
    }

    /// Returns null for a detached thread. No attachment is performed.
    pub fn getEnv(vm: *JavaVM) VmError!?*Env {
        var env: ?*Env = null;
        const status = vm.slot(6, fn (*JavaVM, *?*Env, i32) callconv(.c) i32)(vm, &env, version_1_6);
        if (status == -2) return null;
        try vmStatus(status);
        return env orelse error.VmFailure;
    }

    fn attach(vm: *JavaVM, comptime index: usize) VmError!*Env {
        var env: ?*Env = null;
        try vmStatus(vm.slot(index, fn (*JavaVM, *?*Env, ?*anyopaque) callconv(.c) i32)(vm, &env, null));
        return env orelse error.VmFailure;
    }

    /// Returns the existing Env if attached. Detach only threads you attached.
    pub fn attachCurrentThread(vm: *JavaVM) VmError!*Env {
        return vm.attach(4);
    }

    /// Daemon status applies only to a new attachment.
    pub fn attachCurrentThreadAsDaemon(vm: *JavaVM) VmError!*Env {
        return vm.attach(7);
    }

    /// Invalidates this thread's Env and local references.
    pub fn detachCurrentThread(vm: *JavaVM) VmError!void {
        try vmStatus(vm.slot(5, fn (*JavaVM) callconv(.c) i32)(vm));
    }
};

const Throwable = @import("android.zig").java.lang.Throwable;
const nio = @import("android.zig").java.nio;

// JNI specification, JNIEnv function table. Only the A variants are used.
pub const Env = extern struct {
    functions: [*]const *const anyopaque,

    fn slot(env: *Env, comptime index: usize, comptime F: type) *const F {
        return @ptrCast(@alignCast(env.functions[index]));
    }

    pub fn getVersion(env: *Env) i32 {
        return env.slot(4, fn (*Env) callconv(.c) i32)(env);
    }

    /// Borrowed VM pointer, valid until VM shutdown.
    pub fn getJavaVM(env: *Env) VmError!*JavaVM {
        var vm: ?*JavaVM = null;
        try vmStatus(env.slot(219, fn (*Env, *?*JavaVM) callconv(.c) i32)(env, &vm));
        return vm orelse error.VmFailure;
    }

    /// Caller owns the returned local reference. The exception remains pending.
    pub fn exceptionOccurred(env: *Env) ?Throwable.Ref {
        return @ptrCast(env.slot(15, fn (*Env) callconv(.c) ?Object)(env));
    }

    /// JNI prints the exception and clears it as a side effect.
    pub fn exceptionDescribe(env: *Env) void {
        env.slot(16, fn (*Env) callconv(.c) void)(env);
    }

    /// Borrows throwable. Success leaves a Java exception pending.
    pub fn throw(env: *Env, throwable: anytype) Error!void {
        try env.check();
        if (env.slot(13, fn (*Env, Object) callconv(.c) i32)(env, checked(Throwable, throwable)) != 0)
            return error.ThrowFailed;
    }

    /// Borrows a modified UTF-8 message. Success leaves a Java exception pending.
    pub fn throwNew(env: *Env, comptime Class: type, message: Text) Error!void {
        if (comptime !isAssignable(Class, Throwable)) @compileError("Expected a Java Throwable class");
        const cls = try ClassCache(Class).get(env);
        if (env.slot(14, fn (*Env, Object, [*:0]const u8) callconv(.c) i32)(env, cls, message.ptr) != 0)
            return error.ThrowFailed;
    }

    /// The caller owns the local ByteBuffer reference and must keep memory
    /// accessible until every Java and native user has finished with it.
    pub fn newDirectByteBuffer(env: *Env, memory: []u8) Error!nio.ByteBuffer.Ref {
        try env.check();
        if (memory.len > std.math.maxInt(i32)) return error.InvalidCapacity;
        const result = env.slot(229, fn (*Env, [*]u8, i64) callconv(.c) ?Object)(env, memory.ptr, @intCast(memory.len));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    /// Borrowed base address, independent of position. Respect read-only buffers.
    pub fn getDirectBufferAddress(env: *Env, buffer: anytype) Error!?[*]u8 {
        try env.check();
        const result = env.slot(230, fn (*Env, Object) callconv(.c) ?[*]u8)(env, checked(nio.Buffer, buffer));
        try env.check();
        return result;
    }

    /// Capacity in elements, or -1 if unavailable. Only ByteBuffer counts bytes.
    pub fn getDirectBufferCapacity(env: *Env, buffer: anytype) Error!i64 {
        try env.check();
        const result = env.slot(231, fn (*Env, Object) callconv(.c) i64)(env, checked(nio.Buffer, buffer));
        try env.check();
        return result;
    }

    /// Compares Java object identity, including null references.
    pub fn isSameObject(env: *Env, a: anytype, b: anytype) bool {
        return env.slot(24, fn (*Env, ?Object, ?Object) callconv(.c) u8)(env, rawRef(a), rawRef(b)) != 0;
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

    /// Creates an owned strong global reference. Release once with deleteGlobalRef.
    pub fn newGlobalRef(env: *Env, obj: anytype) Error!@TypeOf(obj) {
        if (@TypeOf(obj) != Object) _ = comptime refClass(@TypeOf(obj));
        try env.check();
        const result = env.slot(21, fn (*Env, Object) callconv(.c) ?Object)(env, @ptrCast(obj));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    /// Releases a global reference after all threads stop using it.
    pub fn deleteGlobalRef(env: *Env, obj: anytype) void {
        const raw = rawRef(obj) orelse return;
        env.slot(22, fn (*Env, Object) callconv(.c) void)(env, raw);
    }

    fn rawRef(obj: anytype) ?Object {
        const T = @TypeOf(obj);
        if (T == @TypeOf(null)) return null;
        if (T != Object and T != ?Object) _ = comptime refClass(if (@typeInfo(T) == .optional) @typeInfo(T).optional.child else T);
        return @ptrCast(obj);
    }

    pub fn deleteLocalRef(env: *Env, obj: anytype) void {
        const raw = rawRef(obj) orelse return;
        env.slot(23, fn (*Env, ?Object) callconv(.c) void)(env, raw);
    }

    /// Java instanceof semantics for borrowed raw or typed references. Null is false.
    pub fn isInstanceOf(env: *Env, comptime Class: type, obj: anytype) Error!bool {
        return (try env.cast(Class, obj)) != null;
    }

    /// Borrows the same JNI handle on success. Null or an incompatible class
    /// returns null. The result must not be released separately from the input.
    pub fn cast(env: *Env, comptime Class: type, obj: anytype) Error!?Class.Ref {
        // JNI IsInstanceOf accepts null for every class, unlike Java instanceof.
        const raw = rawRef(obj) orelse {
            try env.check();
            return null;
        };
        const cls = try ClassCache(Class).get(env);
        const matches = env.slot(32, fn (*Env, Object, Object) callconv(.c) u8)(env, raw, cls);
        try env.check();
        return if (matches != 0) @ptrCast(raw) else null;
    }

    /// Returns a local class reference. Use slash-separated JVM names.
    pub fn findClass(env: *Env, name: Text) Error!Object {
        try env.check();
        const result = env.slot(6, fn (*Env, [*:0]const u8) callconv(.c) ?Object)(env, name.ptr);
        try env.check();
        return result orelse error.LookupFailed;
    }

    /// Caller owns the returned local reference. Input uses JNI modified UTF-8.
    pub fn newStringUTF(env: *Env, text: Text) Error!@import("android.zig").java.lang.String.Ref {
        try env.check();
        const result = env.slot(167, fn (*Env, [*:0]const u8) callconv(.c) ?Object)(env, text.ptr);
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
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
    var offsets: [255]usize = undefined;
    var kinds: [255]Kind = undefined;
    var count: usize = 0;
    var i: usize = 1;
    while (desc[i] != ')') {
        offsets[count] = i;
        kinds[count] = Kind.from(desc[i]);
        count += 1;
        while (desc[i] == '[') i += 1;
        if (desc[i] == 'L') while (desc[i] != ';') {
            i += 1;
        };
        i += 1;
    }
    const args = kinds[0..count].*;
    const starts = offsets[0..count].*;
    const tail = desc[i + 1 ..];
    const ret = Kind.from(tail[0]);
    return struct {
        const params = args;
        const positions = starts;
        const returns = tail;
        const result = ret;
    };
}

pub const Dispatch = enum { instance, static, constructor };

/// The build option is optional for standalone copies of the bindings.
pub const min_sdk: ?u32 = @import("androidmeta_options.zig").min_sdk;

fn checkApi(comptime owner: Text, comptime name: Text, comptime desc: Text, comptime api: Api) void {
    const root = @import("root");
    if (min_sdk) |level| {
        if (api.since) |since| {
            if (since > level) @compileError(std.fmt.comptimePrint("{s}.{s}{s} requires Android API {d} (min_sdk = {d})", .{ owner, name, desc, since, level }));
        }
        if (api.removed) |removed| {
            if (removed <= level) @compileError(std.fmt.comptimePrint("{s}.{s}{s} removed in Android API {d} (min_sdk = {d})", .{ owner, name, desc, removed, level }));
        }
    }
    if (@hasDecl(root, "androidApiCheck")) root.androidApiCheck(owner, name, desc, api);
}

fn Binding(comptime Owner: type, comptime name: Text, comptime desc: Text, comptime mode: Dispatch, comptime version: Api) type {
    const sig = signature(desc);
    const receiver = @intFromBool(mode == .instance);
    const ret = sig.result;
    return struct {
        var method_id: Slot(ID) = .{};
        pub const Context = *Env;
        pub const Result = Error!(if (mode == .constructor) Owner.Ref else resultType(sig.returns));
        pub const shape = blk: {
            var bits: u256 = if (mode == .instance) 3 else 1;
            for (sig.params) |kind| bits = (bits << 1) | @intFromBool(kind == .object);
            break :blk bits;
        };

        pub fn Param(comptime i: usize) type {
            return sig.params[i - receiver].Type();
        }

        pub fn invoke(env: *Env, args: anytype) Result {
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &method_id, if (mode == .static) 113 else 33, cls, name, desc);
            var values: [sig.params.len]Value = undefined;
            inline for (sig.params, 0..) |kind, i| {
                const x = args[i + receiver];
                values[i] = if (kind == .object) .{ .l = nullable(javaType(desc[sig.positions[i]..]), x) } else kind.pack(x);
            }
            const target = if (mode == .instance) checked(Owner, args[0]) else cls;
            const slot_index = if (mode == .constructor) 30 else (if (mode == .static) @as(usize, 116) else 36) + 3 * @backingInt(ret);
            const R = if (mode == .constructor) ?Object else ret.Abi();
            const raw = env.slot(slot_index, fn (*Env, Object, ID, [*]const Value) callconv(.c) R)(env, target, id, &values);
            try env.check();
            if (mode == .constructor) return @ptrCast(raw orelse return error.AllocationFailed);
            if (ret == .object) return @ptrCast(raw);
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
    const T = resultType(desc);
    const Raw = kind.Abi();
    return struct {
        var field_id: Slot(ID) = .{};
        pub const api = version;
        pub const get = if (static) getStatic else getInstance;
        pub const set = if (final) @compileError("Cannot assign a final Java field") else if (static) setStatic else setInstance;

        fn getStatic(env: *Env) Error!T {
            return read(env, null);
        }
        fn getInstance(env: *Env, obj: anytype) Error!T {
            return read(env, checked(Owner, obj));
        }
        fn setStatic(env: *Env, x: anytype) Error!void {
            return write(env, null, x);
        }
        fn setInstance(env: *Env, obj: anytype, x: anytype) Error!void {
            return write(env, checked(Owner, obj), x);
        }

        fn read(env: *Env, obj: ?Object) Error!T {
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &field_id, if (static) 144 else 94, cls, name, desc);
            const index = (if (static) @as(usize, 145) else 95) + @backingInt(kind);
            const raw = env.slot(index, fn (*Env, Object, ID) callconv(.c) Raw)(env, obj orelse cls, id);
            try env.check();
            if (kind == .object) return @ptrCast(raw);
            return if (kind == .boolean) raw != 0 else raw;
        }

        fn write(env: *Env, obj: ?Object, input: anytype) Error!void {
            const x: kind.Type() = if (kind == .object) nullable(javaType(desc), input) else input;
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &field_id, if (static) 144 else 94, cls, name, desc);
            const index = (if (static) @as(usize, 154) else 104) + @backingInt(kind);
            env.slot(index, fn (*Env, Object, ID, Raw) callconv(.c) void)(env, obj orelse cls, id, if (kind == .boolean) @intFromBool(x) else x);
            try env.check();
        }
    };
}

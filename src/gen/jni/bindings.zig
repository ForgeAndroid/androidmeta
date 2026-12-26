const std = @import("std");
const Env = @import("env.zig").Env;
const Object = @import("types.zig").Object;
const ID = @import("types.zig").ID;
const Text = @import("types.zig").Text;
const Error = @import("types.zig").Error;
const Value = @import("types.zig").Value;
const Array = @import("types.zig").Array;
const checked = @import("types.zig").checked;
const nullable = @import("types.zig").nullable;
const Api = @import("types.zig").Api;
const Slot = @import("cache.zig").Slot;
const ClassCache = @import("cache.zig").ClassCache;
const cachedID = @import("cache.zig").cachedID;
const adapters = @import("../arity.zig");
fn javaType(comptime desc: []const u8) type {
    if (desc[0] == '[') return Array(javaType(desc[1..]));
    if (desc[0] != 'L') return Kind.from(desc[0]).Type();
    const name = desc[1..std.mem.findScalar(u8, desc, ';').?];
    var pkg = @import("../android.zig");
    if (std.mem.findScalar(u8, name, '/') == null) pkg = pkg._default;
    var parts = std.mem.splitScalar(u8, name, '/');
    if (std.mem.startsWith(u8, name, "android/")) _ = parts.next();
    while (parts.next()) |part| pkg = @field(pkg, part);
    return pkg;
}

fn resultType(comptime desc: []const u8) type {
    return if (Kind.from(desc[0]) == .object) ?javaType(desc).Ref else javaType(desc);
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

    fn suffix(comptime k: Kind) []const u8 {
        const tag = @tagName(k);
        return &[_]u8{std.ascii.toUpper(tag[0])} ++ tag[1..];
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
const min_sdk = @import("../jni.zig").min_sdk;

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
            const id = try cachedID(env, &method_id, if (mode == .static) "GetStaticMethodID" else "GetMethodID", cls, name, desc);
            var values: [sig.params.len]Value = undefined;
            inline for (sig.params, 0..) |kind, i| {
                const x = args[i + receiver];
                values[i] = if (kind == .object) .{ .l = nullable(javaType(desc[sig.positions[i]..]), x) } else kind.pack(x);
            }
            const target = if (mode == .instance) checked(Owner, args[0]) else cls;
            const entry = comptime if (mode == .constructor) "NewObjectA" else (if (mode == .static) "CallStatic" else "Call") ++ ret.suffix() ++ "MethodA";
            const raw = @field(env.functions.*, entry)(env, target, id, &values);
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
    const field_name = (if (static) "Static" else "") ++ kind.suffix() ++ "Field";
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
            const id = try cachedID(env, &field_id, if (static) "GetStaticFieldID" else "GetFieldID", cls, name, desc);
            const raw = @field(env.functions.*, "Get" ++ field_name)(env, obj orelse cls, id);
            try env.check();
            if (kind == .object) return @ptrCast(raw);
            return if (kind == .boolean) raw != 0 else raw;
        }

        fn write(env: *Env, obj: ?Object, input: anytype) Error!void {
            const x: kind.Type() = if (kind == .object) nullable(javaType(desc), input) else input;
            comptime checkApi(Owner.jni_name, name, desc, version);
            const cls = try ClassCache(Owner).get(env);
            const id = try cachedID(env, &field_id, if (static) "GetStaticFieldID" else "GetFieldID", cls, name, desc);
            @field(env.functions.*, "Set" ++ field_name)(env, obj orelse cls, id, if (kind == .boolean) @intFromBool(x) else x);
            try env.check();
        }
    };
}

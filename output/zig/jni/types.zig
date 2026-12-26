const std = @import("std");
/// Raw JNI handle. The caller guarantees class compatibility and reference lifetime.
pub const Object = *opaque {};
pub const ID = *opaque {};
pub const Error = error{ JavaException, LookupFailed, AllocationFailed, ThrowFailed, InvalidCapacity, InvalidLength, JniFailure };
pub const Text = [:0]const u8;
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
        pub const Ref = @import("../jni.zig").Ref(@This());
        pub const component = Element;
        pub const jni_name = "[" ++ elementDescriptor(Element);
        pub const super = @import("../android.zig").java.lang.Object;
        pub const interfaces = .{ @import("../android.zig").java.lang.Cloneable, @import("../android.zig").java.io.Serializable };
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

pub fn refClass(comptime T: type) type {
    if (@typeInfo(T) == .pointer) {
        const P = @typeInfo(T).pointer.child;
        if (@typeInfo(P) == .@"opaque" and @hasDecl(P, "Class") and T == Ref(P.Class)) return P.Class;
    }
    @compileError("Expected a typed JNI reference, got " ++ @typeName(T));
}

pub fn checked(comptime Expected: type, obj: anytype) Object {
    if (@TypeOf(obj) == Object) return obj;
    comptime {
        const Actual = refClass(@TypeOf(obj));
        if (!isAssignable(Actual, Expected))
            @compileError("JNI expected " ++ @typeName(Expected) ++ ", got " ++ @typeName(Actual));
    }
    return @ptrCast(obj);
}

pub fn nullable(comptime Expected: type, obj: anytype) ?Object {
    if (@TypeOf(obj) == @TypeOf(null)) return null;
    if (@typeInfo(@TypeOf(obj)) == .optional) return checked(Expected, obj orelse return null);
    return checked(Expected, obj);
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

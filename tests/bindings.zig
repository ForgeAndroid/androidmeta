const std = @import("std");
const android = @import("android");
const jni = android.jni;
const Paint = android.graphics.Paint;
const Env = *jni.Env;
const Obj = jni.Object;

test "generated signatures preserve dispatch, overloads, nullability and Java primitives" {
    const E = jni.Error;
    comptime {
        _ = @as(fn (Env) E!Obj, Paint.new.none);
        _ = @as(fn (Env, Obj, i32) E!void, Paint.setColor.int);
        _ = @as(fn (Env, Obj, i64) E!void, Paint.setColor.long);
        _ = @as(fn (Env, Obj, bool) E!void, Paint.setAntiAlias);
        _ = @as(fn (Env, Obj) E!void, android.animation.Animator.@"resume");
        _ = @as(fn (Env, Obj, ?Obj, i32, i32, f32, f32, ?Obj) E!void, android.graphics.Canvas.drawText.String_int_int_float_float_Paint);
        _ = @as(fn (Env, i32) E!?Obj, android.java.lang.String.valueOf.int);
        _ = @as(fn (Env, Obj) E!?Obj, android.java.lang.String.getBytes.none);
        _ = @as(fn (Env, Obj, i32) E!void, android.graphics.Rect.left.set);
        _ = @as(fn (Env) E!i32, android.os.Build.VERSION.SDK_INT.get);
    }
    try std.testing.expectEqualStrings("android/graphics/Bitmap$Config", android.graphics.Bitmap.Config.jni_name);
    try std.testing.expectEqual(-65536, android.graphics.Color.RED);
    try std.testing.expectEqual(4, android.os.Build.VERSION.SDK_INT.api.since.?);
    try std.testing.expectEqual(8, @sizeOf(jni.Value));
}

test "pending exception stops JNI lookup without clearing the exception" {
    const Mock = struct {
        fn pending(_: Env) callconv(.c) u8 {
            return 1;
        }
    };
    var slots: [229]*const anyopaque = undefined;
    slots[228] = @ptrCast(&Mock.pending);
    var env = jni.Env{ .functions = &slots };
    try std.testing.expectError(error.JavaException, Paint.new.none(&env));
}

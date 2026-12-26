const std = @import("std");
const android = @import("android");
const jni = android.jni;
const Paint = android.graphics.Paint;
const Env = *jni.Env;
const Obj = jni.Object;

test "generated signatures preserve dispatch, overloads, nullability and Java primitives" {
    const E = jni.Error;
    comptime {
        const String = android.java.lang.String;
        _ = @as(fn (Env) E!Paint.Ref, Paint.new.none);
        _ = @as(fn (Env, i32) E!?String.Ref, String.valueOf.int);
        _ = @as(fn (Env) E!i32, android.os.Build.VERSION.SDK_INT.get);
        try std.testing.expect(@TypeOf(String.getBytes.none(undefined, @as(String.Ref, undefined))) == E!?jni.Array(i8).Ref);
        try std.testing.expect(@sizeOf(Paint.Ref) == @sizeOf(Obj));
        try std.testing.expect(Paint.Ref != android.graphics.Bitmap.Ref);
        try std.testing.expect(android.widget.Button.super == android.widget.TextView);
        try std.testing.expect(jni.isAssignable(android.widget.Button, android.view.View));
        try std.testing.expect(!jni.isAssignable(android.view.View, android.widget.Button));
        try std.testing.expect(!jni.isAssignable(android.graphics.Bitmap, Paint));
        try std.testing.expect(jni.isAssignable(String, android.java.lang.CharSequence));
        try std.testing.expect(jni.isAssignable(android.java.util.ArrayList, android.java.lang.Iterable));
        try std.testing.expect(jni.isAssignable(jni.Array(String), jni.Array(android.java.lang.CharSequence)));
        try std.testing.expect(jni.isAssignable(jni.Array(i8), android.java.lang.Object));
        try std.testing.expect(!jni.isAssignable(jni.Array(i8), jni.Array(i32)));
    }
    try std.testing.expectEqualStrings("android/graphics/Bitmap$Config", android.graphics.Bitmap.Config.jni_name);
    try std.testing.expectEqual(-65536, android.graphics.Color.RED);
    try std.testing.expectEqual(4, android.os.Build.VERSION.SDK_INT.api.since.?);
    try std.testing.expectEqual(8, @sizeOf(jni.Value));
}

test "null casts skip class lookup and array names use JVM descriptors" {
    const Mock = struct {
        fn clear(_: Env) callconv(.c) u8 {
            return 0;
        }
    };
    var slots: jni.abi.JNINativeInterface = undefined;
    slots.ExceptionCheck = &Mock.clear;
    var env = jni.Env{ .functions = &slots };
    try std.testing.expect(!try env.isInstanceOf(Paint, @as(?Obj, null)));
    try std.testing.expect(try env.cast(Paint, @as(?Paint.Ref, null)) == null);
    try std.testing.expectEqualStrings("[[Ljava/lang/String;", jni.Array(jni.Array(android.java.lang.String)).jni_name);
    try std.testing.expectEqualStrings("[I", jni.Array(i32).jni_name);
}

test "pending exception stops JNI lookup without clearing the exception" {
    const Mock = struct {
        fn pending(_: Env) callconv(.c) u8 {
            return 1;
        }
    };
    var slots: jni.abi.JNINativeInterface = undefined;
    slots.ExceptionCheck = &Mock.pending;
    var env = jni.Env{ .functions = &slots };
    try std.testing.expectError(error.JavaException, Paint.new.none(&env));
    try std.testing.expectError(error.JavaException, env.cast(Paint, @as(Obj, @ptrFromInt(1))));
    try std.testing.expectError(error.JavaException, env.isInstanceOf(Paint, null));
    const context: android.app.Activity.Ref = @ptrFromInt(6);
    try std.testing.expectError(error.JavaException, android.widget.Button.new.Context(&env, context));
    const button: android.widget.Button.Ref = @ptrFromInt(1);
    const text: android.java.lang.String.Ref = @ptrFromInt(2);
    const pm = android.content.pm;
    const info: pm.ApplicationInfo.Ref = @ptrFromInt(7);
    const Button = android.widget.Button;
    const raw_button: jni.Object = @ptrCast(button);
    const raw_text: ?jni.Object = @ptrCast(text);
    const raw_info: jni.Object = @ptrCast(info);
    try std.testing.expectError(error.JavaException, Button.super.setText.CharSequence(&env, raw_button, text));
    try std.testing.expectError(error.JavaException, pm.PackageItemInfo.nonLocalizedLabel.set(&env, raw_info, raw_text));
    try std.testing.expectError(error.JavaException, pm.PackageItemInfo.nonLocalizedLabel.set(&env, info, @as(?android.java.lang.String.Ref, text)));
    try std.testing.expectError(error.JavaException, pm.PackageItemInfo.nonLocalizedLabel.get(&env, info));
    try std.testing.expectError(error.JavaException, Button.super.setText.CharSequence(&env, button, raw_text));
    const paint: Paint.Ref = @ptrFromInt(3);
    const canvas: android.graphics.Canvas.Ref = @ptrFromInt(4);
    const animator: android.animation.Animator.Ref = @ptrFromInt(5);
    try std.testing.expectError(error.JavaException, android.view.View.setVisibility(&env, button, android.view.View.VISIBLE));
    try std.testing.expectError(error.JavaException, android.widget.TextView.setText.CharSequence(&env, button, text));
    try std.testing.expectError(error.JavaException, android.widget.TextView.setText.CharSequence(&env, button, null));
    try std.testing.expectError(error.JavaException, android.graphics.Canvas.drawText.String_int_int_float_float_Paint(&env, canvas, text, 0, 1, 0.5, 1, paint));
    if (comptime (jni.min_sdk orelse 36) >= 29)
        try std.testing.expectError(error.JavaException, Paint.setColor.long(&env, paint, 1));
    try std.testing.expectError(error.JavaException, Paint.setAntiAlias(&env, paint, true));
    if (comptime (jni.min_sdk orelse 36) >= 19)
        try std.testing.expectError(error.JavaException, android.animation.Animator.@"resume"(&env, animator));
}

test "cache separates owners, retries failed lookups and releases global refs" {
    const Fake = struct {
        var classes: usize = 0;
        var lookups: usize = 0;
        var deleted: usize = 0;
        var locals: usize = 0;
        var pending = false;

        fn exception(_: Env) callconv(.c) u8 {
            return @intFromBool(pending);
        }
        fn find(_: Env, _: [*:0]const u8) callconv(.c) ?Obj {
            classes += 1;
            return @ptrFromInt(classes);
        }
        fn global(_: Env, obj: Obj) callconv(.c) ?Obj {
            return obj;
        }
        fn freeLocal(_: Env, _: ?Obj) callconv(.c) void {
            locals += 1;
        }
        fn freeGlobal(_: Env, _: Obj) callconv(.c) void {
            deleted += 1;
        }
        fn lookup(_: Env, cls: Obj, _: [*:0]const u8, _: [*:0]const u8) callconv(.c) ?jni.ID {
            lookups += 1;
            if (lookups == 1) return null;
            return @ptrCast(cls);
        }
        fn call(_: Env, _: Obj, method: jni.ID, _: ?[*]const jni.Value) callconv(.c) i32 {
            return @intCast(@intFromPtr(method));
        }
    };
    var table: jni.abi.JNINativeInterface = undefined;
    table.FindClass = &Fake.find;
    table.NewGlobalRef = &Fake.global;
    table.DeleteGlobalRef = &Fake.freeGlobal;
    table.DeleteLocalRef = &Fake.freeLocal;
    table.GetMethodID = &Fake.lookup;
    table.CallIntMethodA = &Fake.call;
    table.ExceptionCheck = &Fake.exception;
    var env = jni.Env{ .functions = &table };
    defer jni.clearCache(&env);
    const obj: android.java.lang.String.Ref = @ptrFromInt(123);
    const String = android.java.lang.String;
    const Builder = android.java.lang.StringBuilder;
    try std.testing.expectError(error.LookupFailed, String.length(&env, obj));
    for (0..10) |_| {
        try std.testing.expectEqual(1, try String.length(&env, obj));
        try std.testing.expectEqual(2, try Builder.length(&env, @as(Builder.Ref, @ptrFromInt(124))));
    }
    Fake.pending = true;
    try std.testing.expectError(error.JavaException, String.length(&env, obj));
    Fake.pending = false;
    try std.testing.expectEqual(2, Fake.classes);
    try std.testing.expectEqual(2, Fake.locals);
    try std.testing.expectEqual(3, Fake.lookups);
    jni.clearCache(&env);
    jni.clearCache(&env);
    try std.testing.expectEqual(2, Fake.deleted);
    try std.testing.expectEqual(3, try String.length(&env, obj));
    try std.testing.expectEqual(4, Fake.lookups);
}

test "public framework attributes expose enums, flags and raw signed bits" {
    const attr = android.attr;
    try std.testing.expectEqual(android.R.attr.orientation, attr.orientation.id);
    try std.testing.expectEqual(attr.Format.@"enum", attr.orientation.format);
    try std.testing.expectEqual(1, attr.orientation.vertical);
    try std.testing.expectEqual(0x51, attr.gravity.center_horizontal | attr.gravity.bottom);
    try std.testing.expectEqual(2, attr.launchMode.singleTask);
    try std.testing.expectEqual(0xffffffff, attr.layout_width.match_parent);
}

test "JavaVM reports detached threads and unsupported JNI versions separately" {
    const Mock = struct {
        var status: i32 = -2;
        fn get(_: *jni.JavaVM, _: *?Env, version: i32) callconv(.c) i32 {
            std.debug.assert(version == 0x00010006);
            return status;
        }
    };
    var slots: jni.abi.JNIInvokeInterface = undefined;
    slots.GetEnv = &Mock.get;
    var vm = jni.JavaVM{ .functions = &slots };
    try std.testing.expect(try vm.getEnv() == null);
    Mock.status = -3;
    try std.testing.expectError(error.UnsupportedVersion, vm.getEnv());
    Mock.status = -4;
    try std.testing.expectError(error.OutOfMemory, vm.getEnv());
}

test "exceptionDescribe dispatches with an exception pending" {
    const Mock = struct {
        var pending = true;
        fn describe(_: Env) callconv(.c) void {
            pending = false;
        }
    };
    var slots: jni.abi.JNINativeInterface = undefined;
    slots.ExceptionDescribe = &Mock.describe;
    var env = jni.Env{ .functions = &slots };
    env.exceptionDescribe();
    try std.testing.expect(!Mock.pending);
}

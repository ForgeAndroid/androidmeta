const android = @import("android");
const jni = android.jni;
const Paint = android.graphics.Paint;

export fn Java_app_hello_Main_paintRed(env: *jni.Env, _: jni.Object, paint: ?jni.Object) callconv(.c) void {
    Paint.setColor.int(env, paint orelse return, android.graphics.Color.RED) catch return;
}

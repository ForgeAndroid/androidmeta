const android = @import("android");
const jni = android.jni;
const lang = android.java.lang;
const Tokenizer = android.java.io.StreamTokenizer;

fn check(env: *jni.Env, tokenizer: Tokenizer.Ref) !?jni.Array(i8).Ref {
    try Tokenizer.ttype.set(env, tokenizer, 123);
    if (try Tokenizer.ttype.get(env, tokenizer) != 123) return null;
    const stdout = try lang.System.out.get(env) orelse return null;
    defer env.deleteLocalRef(stdout);
    const sb = try lang.StringBuilder.new.none(env);
    defer env.deleteLocalRef(sb);
    const same = try lang.StringBuilder.append.int(env, sb, 42) orelse return null;
    defer env.deleteLocalRef(same);
    const text = try lang.StringBuilder.toString(env, sb) orelse return null;
    defer env.deleteLocalRef(text);
    const raw: jni.Object = @ptrCast(text);
    if (!try env.isInstanceOf(lang.CharSequence, raw)) return null;
    if (try env.isInstanceOf(lang.StringBuilder, text)) return null;
    if (try env.isInstanceOf(lang.Object, null)) return null;
    if (try env.cast(lang.String, @as(?jni.Object, null)) != null) return null;
    if (try env.cast(lang.String, sb) != null) return null;
    const seq = try env.cast(lang.CharSequence, raw) orelse return null;
    const restored = try env.cast(lang.String, seq) orelse return null;
    if (restored != text or try lang.String.length(env, restored) != 2) return null;
    const appended = try lang.StringBuilder.append.CharSequence(env, sb, text) orelse return null;
    defer env.deleteLocalRef(appended);
    if (try lang.CharSequence.length(env, appended) != 4) return null;
    if (try lang.String.isEmpty(env, text)) return null;
    if (try lang.Integer.parseInt.String_int(env, text, 10) != 42) return null;
    if (try lang.Math.abs.double(env, -1.25) != 1.25) return null;
    if (try lang.Math.abs.long(env, -5000000000) != 5000000000) return null;
    const bytes = try lang.String.getBytes.none(env, text);
    if (try env.isInstanceOf(jni.Array(lang.String), bytes)) return null;
    return env.cast(jni.Array(i8), bytes);
}

export fn Java_Smoke_check(env: *jni.Env, _: jni.Object, tokenizer: Tokenizer.Ref) callconv(.c) ?jni.Array(i8).Ref {
    return check(env, tokenizer) catch null;
}

export fn Java_Smoke_fail(env: *jni.Env, _: jni.Object) callconv(.c) void {
    const bad = env.newStringUTF("bad") catch return;
    defer env.deleteLocalRef(bad);
    _ = lang.Integer.parseInt.String(env, bad) catch return;
}

export fn Java_Smoke_clear(env: *jni.Env, _: jni.Object) callconv(.c) void {
    jni.clearCache(env);
}

const std = @import("std");

fn worker(vm: *jni.JavaVM, text: lang.String.Ref, daemon: bool, success: *bool) void {
    if ((vm.getEnv() catch return) != null) return;
    const env = (if (daemon) vm.attachCurrentThreadAsDaemon() else vm.attachCurrentThread()) catch return;
    const ok = (vm.getEnv() catch null) == env and (lang.String.length(env, text) catch -1) == 3;
    vm.detachCurrentThread() catch return;
    success.* = ok and (vm.getEnv() catch return) == null;
}

fn exercise(env: *jni.Env) !void {
    const vm = try env.getJavaVM();
    if (try vm.getEnv() != env or env.getVersion() < jni.version_1_6) return error.BadEnv;
    const local = try env.newStringUTF("jni");
    defer env.deleteLocalRef(local);
    const global = try env.newGlobalRef(local);
    defer env.deleteGlobalRef(global);
    if (!env.isSameObject(local, global)) return error.BadGlobal;
    for ([_]bool{ false, true }) |daemon| {
        var success = false;
        const thread = try std.Thread.spawn(.{}, worker, .{ vm, global, daemon, &success });
        thread.join();
        if (!success) return error.BadThread;
    }

    const Buffer = android.java.nio.ByteBuffer;
    var data = [_]u8{ 42, 0 };
    const direct = try env.newDirectByteBuffer(&data);
    defer env.deleteLocalRef(direct);
    if (try env.getDirectBufferCapacity(direct) != 2 or try env.getDirectBufferAddress(direct) != data[0..].ptr) return error.BadAddress;
    if (try Buffer.get.int(env, direct, 0) != 42) return error.BadRead;
    const alias = try Buffer.put.int_byte(env, direct, 1, 17);
    defer env.deleteLocalRef(alias);
    if (data[1] != 17) return error.BadWrite;
    const heap = try Buffer.allocate(env, 2) orelse return error.NoBuffer;
    defer env.deleteLocalRef(heap);
    if (try env.getDirectBufferCapacity(heap) != -1 or try env.getDirectBufferAddress(heap) != null) return error.BadHeap;

    try exerciseReferences(env);
    try env.throwNew(lang.IllegalArgumentException, "from Zig");
    const ex = env.exceptionOccurred() orelse return error.MissingException;
    defer env.deleteLocalRef(ex);
    env.exceptionClear();
    try env.throw(ex);
}

export fn Java_Smoke_exercise(env: *jni.Env, _: jni.Object) callconv(.c) void {
    exercise(env) catch |err| std.debug.print("exercise failed: {s}\n", .{@errorName(err)});
}

fn increment(_: *jni.Env, _: jni.Object, n: i32) callconv(.c) i32 {
    return n +% 1;
}

fn exerciseReferences(env: *jni.Env) !void {
    try env.ensureLocalCapacity(32);
    try env.pushLocalFrame(32);
    defer _ = env.popLocalFrame(null);
    const units = [_]u16{ 'A', 0, 0xd83d, 0xde00 };
    const text = try env.newString(&units);
    if (env.getObjectRefType(text) != .local) return error.BadRefType;
    const chars = try env.getStringChars(text);
    defer env.releaseStringChars(text, chars);
    if (!std.mem.eql(u16, chars, &units)) return error.BadChars;
    var pair: [2]u16 = undefined;
    try env.getStringRegion(text, 2, &pair);
    if (!std.mem.eql(u16, &pair, units[2..])) return error.BadRegion;
    const bytes = try env.getStringUTFChars(text);
    defer env.releaseStringUTFChars(text, bytes);
    if (try env.getStringUTFLength(text) != 9 or !std.mem.eql(u8, bytes, "A\xc0\x80\xed\xa0\xbd\xed\xb8\x80")) return error.BadUTF;

    var region: [13]u8 = undefined;
    try env.getStringUTFRegion(text, 0, 4, &region);
    if (!std.mem.eql(u8, bytes, region[0..bytes.len])) return error.BadUTFRegion;
    const weak = try env.newWeakGlobalRef(text) orelse return error.BadWeak;
    defer env.deleteWeakGlobalRef(weak);
    const strong = try env.newLocalRef(weak) orelse return error.BadLocal;
    if (!env.isSameObject(strong, text)) return error.BadLocal;
    const cls = try env.getObjectClass(text);
    const parent = try env.getSuperclass(cls) orelse return error.NoParent;
    if (!env.isAssignableFrom(cls, parent)) return error.BadParent;
    try env.monitorEnter(text);
    try env.monitorExit(text);

    const objects = try env.newObjectArray(lang.CharSequence, 2, null);
    try env.setObjectArrayElement(objects, 1, text);
    if (try env.getObjectArrayElement(objects, 0) != null or
        !env.isSameObject(try env.getObjectArrayElement(objects, 1), text)) return error.BadObjects;
    inline for (.{ bool, i8, u16, i16, i32, i64, f32, f64 }) |T| {
        const S = if (T == bool) u8 else T;
        const array = try env.newPrimitiveArray(T, 3);
        try env.setArrayRegion(array, 1, &.{ 1, 0 });
        const data = try env.getArrayElements(array);
        data[2] = 1;
        env.releaseArrayElements(array, data, .copy_back);
        var out: [3]S = undefined;
        try env.getArrayRegion(array, 0, &out);
        if (!std.mem.eql(S, &out, &.{ 0, 1, 1 })) return error.BadArray;
    }
    // Raw JNI covers reflection and the critical APIs. No intervening JNI
    // calls are allowed while critical pointers are held.
    const raw_text: jni.Object = @ptrCast(text);
    const f = env.functions;
    const mid = f.GetMethodID(env, cls, "length", "()I") orelse return error.MissingMethod;
    try env.check();
    const reflected = f.ToReflectedMethod(env, cls, mid, 0) orelse return error.NoReflection;
    try env.check();
    if (f.FromReflectedMethod(env, reflected) != mid) return error.BadReflection;
    try env.check();
    const length = f.CallNonvirtualIntMethodA(env, raw_text, cls, mid, null);
    try env.check();
    if (length != 4) return error.BadLength;
    const critical = f.GetStringCritical(env, raw_text, null) orelse return error.NoChars;
    const unit = critical[2];
    f.ReleaseStringCritical(env, raw_text, critical);
    if (unit != units[2]) return error.BadCritical;
    const target = try env.findClass("Smoke$Registered");
    const methods = [_]jni.NativeMethod{.{ .name = "increment", .signature = "(I)I", .fnPtr = @ptrCast(&increment) }};
    try env.registerNatives(target, &methods);
    try env.unregisterNatives(target);
    try env.registerNatives(target, &methods);
}

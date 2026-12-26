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

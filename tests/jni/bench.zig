const android = @import("android");
const jni = android.jni;

// Bench.java selects the input class by kind. Also support the pre-cache bindings.
fn Input(comptime Class: type) type {
    return if (@hasDecl(Class, "Ref")) Class.Ref else jni.Object;
}

export fn Java_Bench_run(env: *jni.Env, _: jni.Object, input: jni.Object, kind: i32, n: i32) callconv(.c) i64 {
    var total: i64 = 0;
    var i: i32 = 0;
    while (i < n) : (i += 1) {
        const result = switch (kind) {
            0 => android.java.lang.String.length(env, @as(Input(android.java.lang.String), @ptrCast(input))),
            1 => android.java.lang.Math.abs.int(env, -i),
            2 => android.java.io.StreamTokenizer.ttype.get(env, @as(Input(android.java.io.StreamTokenizer), @ptrCast(input))),
            else => return -1,
        };
        total += result catch return -1;
    }
    return total;
}

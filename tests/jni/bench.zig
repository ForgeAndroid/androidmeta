const android = @import("android");
const jni = android.jni;

// Bench.java selects the class of the raw input by kind.
export fn Java_Bench_run(env: *jni.Env, _: jni.Object, input: ?jni.Object, kind: i32, n: i32) callconv(.c) i64 {
    var total: i64 = 0;
    var i: i32 = 0;
    while (i < n) : (i += 1) {
        const result = switch (kind) {
            0 => android.java.lang.String.length(env, input orelse return -1),
            1 => android.java.lang.Math.abs.int(env, -i),
            2 => android.java.io.StreamTokenizer.ttype.get(env, input orelse return -1),
            else => return -1,
        };
        total += result catch return -1;
    }
    return total;
}

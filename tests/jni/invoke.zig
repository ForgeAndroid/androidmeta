//! Optional desktop JVM lifecycle test. Link with libjvm.
const jni = @import("android").jni;
const abi = jni.abi;

pub fn main() !void {
    var args = abi.VMInitArgs{ .version = abi.JNI_VERSION_1_6 };
    if (abi.JNI_GetDefaultJavaVMInitArgs(&args) != abi.JNI_OK) return error.BadDefaults;
    var vm: ?*jni.JavaVM = null;
    var env: ?*jni.Env = null;
    if (abi.JNI_CreateJavaVM(&vm, &env, &args) != abi.JNI_OK) return error.CreateFailed;
    const host = vm.?;
    const result = exercise(host, env.?);
    if (host.functions.DestroyJavaVM(host) != abi.JNI_OK) return error.DestroyFailed;
    return result;
}

fn exercise(vm: *jni.JavaVM, env: *jni.Env) !void {
    var list: [1]*jni.JavaVM = undefined;
    var count: i32 = 0;
    if (abi.JNI_GetCreatedJavaVMs(&list, 1, &count) != abi.JNI_OK or count != 1 or list[0] != vm)
        return error.ListFailed;
    const text = try env.newStringUTF("Hello");
    defer env.deleteLocalRef(text);
    if (try env.getStringLength(text) != 5) return error.BadString;
}

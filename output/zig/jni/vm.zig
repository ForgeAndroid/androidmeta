const abi = @import("abi.zig");
const Env = @import("env.zig").Env;
pub const version_1_6: i32 = abi.JNI_VERSION_1_6;
pub const VmError = error{ VmFailure, UnsupportedVersion, OutOfMemory };

pub fn vmStatus(status: i32) VmError!void {
    return switch (status) {
        0 => {},
        abi.JNI_EVERSION => error.UnsupportedVersion,
        abi.JNI_ENOMEM => error.OutOfMemory,
        else => error.VmFailure,
    };
}

/// Borrowed VM handle shared across threads. An Env belongs to one thread only.
pub const JavaVM = extern struct {
    functions: *const abi.JNIInvokeInterface,
    /// Returns null for a detached thread. No attachment is performed.
    pub fn getEnv(vm: *JavaVM) VmError!?*Env {
        var env: ?*Env = null;
        const status = vm.functions.GetEnv(vm, &env, version_1_6);
        if (status == abi.JNI_EDETACHED) return null;
        try vmStatus(status);
        return env orelse error.VmFailure;
    }

    fn attach(vm: *JavaVM, comptime name: []const u8) VmError!*Env {
        var env: ?*Env = null;
        try vmStatus(@field(vm.functions.*, name)(vm, &env, null));
        return env orelse error.VmFailure;
    }

    /// Returns the existing Env if attached. Detach only threads you attached.
    pub fn attachCurrentThread(vm: *JavaVM) VmError!*Env {
        return vm.attach("AttachCurrentThread");
    }

    /// Daemon status applies only to a new attachment.
    pub fn attachCurrentThreadAsDaemon(vm: *JavaVM) VmError!*Env {
        return vm.attach("AttachCurrentThreadAsDaemon");
    }

    /// Invalidates this thread's Env and local references.
    pub fn detachCurrentThread(vm: *JavaVM) VmError!void {
        try vmStatus(vm.functions.DetachCurrentThread(vm));
    }
};

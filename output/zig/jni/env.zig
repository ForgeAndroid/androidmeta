const std = @import("std");
const abi = @import("abi.zig");
const Object = @import("types.zig").Object;
const Text = @import("types.zig").Text;
const Error = @import("types.zig").Error;
const checked = @import("types.zig").checked;
const refClass = @import("types.zig").refClass;
const isAssignable = @import("types.zig").isAssignable;
const JavaVM = @import("vm.zig").JavaVM;
const VmError = @import("vm.zig").VmError;
const vmStatus = @import("vm.zig").vmStatus;
const ClassCache = @import("cache.zig").ClassCache;
const String = @import("../android.zig").java.lang.String;
const nullable = @import("types.zig").nullable;
const Array = @import("types.zig").Array;
const Throwable = @import("../android.zig").java.lang.Throwable;
const nio = @import("../android.zig").java.nio;

pub const Env = extern struct {
    functions: *const abi.JNINativeInterface,
    pub fn getVersion(env: *Env) i32 {
        return env.functions.GetVersion(env);
    }

    /// Borrowed VM pointer, valid until VM shutdown.
    pub fn getJavaVM(env: *Env) VmError!*JavaVM {
        var vm: ?*JavaVM = null;
        try vmStatus(env.functions.GetJavaVM(env, &vm));
        return vm orelse error.VmFailure;
    }

    /// Caller owns the returned local reference. The exception remains pending.
    pub fn exceptionOccurred(env: *Env) ?Throwable.Ref {
        return @ptrCast(env.functions.ExceptionOccurred(env));
    }

    /// JNI prints the exception and clears it as a side effect.
    pub fn exceptionDescribe(env: *Env) void {
        env.functions.ExceptionDescribe(env);
    }

    /// Borrows throwable. Success leaves a Java exception pending.
    pub fn throw(env: *Env, throwable: anytype) Error!void {
        try env.check();
        if (env.functions.Throw(env, checked(Throwable, throwable)) != 0)
            return error.ThrowFailed;
    }

    /// Borrows a modified UTF-8 message. Success leaves a Java exception pending.
    pub fn throwNew(env: *Env, comptime Class: type, message: Text) Error!void {
        if (comptime !isAssignable(Class, Throwable)) @compileError("Expected a Java Throwable class");
        const cls = try ClassCache(Class).get(env);
        if (env.functions.ThrowNew(env, cls, message.ptr) != 0)
            return error.ThrowFailed;
    }

    /// The caller owns the local ByteBuffer reference and must keep memory
    /// accessible until every Java and native user has finished with it.
    pub fn newDirectByteBuffer(env: *Env, memory: []u8) Error!nio.ByteBuffer.Ref {
        try env.check();
        if (memory.len > std.math.maxInt(i32)) return error.InvalidCapacity;
        const result = env.functions.NewDirectByteBuffer(env, memory.ptr, @intCast(memory.len));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    /// Borrowed base address, independent of position. Respect read-only buffers.
    pub fn getDirectBufferAddress(env: *Env, buffer: anytype) Error!?[*]u8 {
        try env.check();
        const result = env.functions.GetDirectBufferAddress(env, checked(nio.Buffer, buffer));
        try env.check();
        return result;
    }

    /// Capacity in elements, or -1 if unavailable. Only ByteBuffer counts bytes.
    pub fn getDirectBufferCapacity(env: *Env, buffer: anytype) Error!i64 {
        try env.check();
        const result = env.functions.GetDirectBufferCapacity(env, checked(nio.Buffer, buffer));
        try env.check();
        return result;
    }

    /// Compares Java object identity, including null references.
    pub fn isSameObject(env: *Env, a: anytype, b: anytype) bool {
        return env.functions.IsSameObject(env, rawRef(a), rawRef(b)) != 0;
    }

    pub fn exceptionCheck(env: *Env) bool {
        return env.functions.ExceptionCheck(env) != 0;
    }

    pub fn exceptionClear(env: *Env) void {
        env.functions.ExceptionClear(env);
    }

    pub fn check(env: *Env) Error!void {
        if (env.exceptionCheck()) return error.JavaException;
    }

    /// Creates an owned strong global reference. Release once with deleteGlobalRef.
    pub fn newGlobalRef(env: *Env, obj: anytype) Error!@TypeOf(obj) {
        if (@TypeOf(obj) != Object) _ = comptime refClass(@TypeOf(obj));
        try env.check();
        const result = env.functions.NewGlobalRef(env, @ptrCast(obj));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    /// Releases a global reference after all threads stop using it.
    pub fn deleteGlobalRef(env: *Env, obj: anytype) void {
        const raw = rawRef(obj) orelse return;
        env.functions.DeleteGlobalRef(env, raw);
    }

    fn rawRef(obj: anytype) ?Object {
        const T = @TypeOf(obj);
        if (T == @TypeOf(null)) return null;
        if (T != Object and T != ?Object) _ = comptime refClass(if (@typeInfo(T) == .optional) @typeInfo(T).optional.child else T);
        return @ptrCast(obj);
    }

    pub fn deleteLocalRef(env: *Env, obj: anytype) void {
        const raw = rawRef(obj) orelse return;
        env.functions.DeleteLocalRef(env, raw);
    }

    /// Java instanceof semantics for borrowed raw or typed references. Null is false.
    pub fn isInstanceOf(env: *Env, comptime Class: type, obj: anytype) Error!bool {
        return (try env.cast(Class, obj)) != null;
    }

    /// Borrows the same JNI handle on success. Null or an incompatible class
    /// returns null. The result must not be released separately from the input.
    pub fn cast(env: *Env, comptime Class: type, obj: anytype) Error!?Class.Ref {
        // JNI IsInstanceOf accepts null for every class, unlike Java instanceof.
        const raw = rawRef(obj) orelse {
            try env.check();
            return null;
        };
        const cls = try ClassCache(Class).get(env);
        const matches = env.functions.IsInstanceOf(env, raw, cls);
        try env.check();
        return if (matches != 0) @ptrCast(raw) else null;
    }

    /// Returns a local class reference. Use slash-separated JVM names.
    pub fn findClass(env: *Env, name: Text) Error!Object {
        try env.check();
        const result = env.functions.FindClass(env, name.ptr);
        try env.check();
        return result orelse error.LookupFailed;
    }

    /// Caller owns the returned local reference. Input uses JNI modified UTF-8.
    pub fn newStringUTF(env: *Env, text: Text) Error!@import("../android.zig").java.lang.String.Ref {
        try env.check();
        const result = env.functions.NewStringUTF(env, text.ptr);
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    fn status(env: *Env, rc: i32) Error!void {
        try env.check();
        if (rc != 0) return error.JniFailure;
    }

    pub fn ensureLocalCapacity(env: *Env, capacity: i32) Error!void {
        if (capacity < 0) return error.InvalidLength;
        try env.check();
        try env.status(env.functions.EnsureLocalCapacity(env, capacity));
    }

    /// Pair every successful push with popLocalFrame on this thread.
    pub fn pushLocalFrame(env: *Env, capacity: i32) Error!void {
        if (capacity <= 0) return error.InvalidLength;
        try env.check();
        try env.status(env.functions.PushLocalFrame(env, capacity));
    }

    /// Invalidates frame locals. Optionally returns one new local in the outer frame.
    pub fn popLocalFrame(env: *Env, keep: anytype) ?Object {
        return env.functions.PopLocalFrame(env, rawRef(keep));
    }

    /// Caller owns the new local. A collected weak reference produces null.
    pub fn newLocalRef(env: *Env, obj: anytype) Error!?Object {
        try env.check();
        const result = env.functions.NewLocalRef(env, rawRef(obj));
        try env.check();
        return result;
    }

    /// Promote with newLocalRef before use. Release with deleteWeakGlobalRef.
    pub fn newWeakGlobalRef(env: *Env, obj: anytype) Error!?Object {
        try env.check();
        const result = env.functions.NewWeakGlobalRef(env, rawRef(obj));
        try env.check();
        return result;
    }

    pub fn deleteWeakGlobalRef(env: *Env, obj: ?Object) void {
        env.functions.DeleteWeakGlobalRef(env, obj);
    }

    pub fn getObjectRefType(env: *Env, obj: anytype) abi.RefType {
        return env.functions.GetObjectRefType(env, rawRef(obj));
    }

    /// Caller owns the local class reference.
    pub fn getObjectClass(env: *Env, obj: anytype) Error!Object {
        try env.check();
        const result = env.functions.GetObjectClass(env, rawRef(obj) orelse return error.LookupFailed);
        try env.check();
        return result orelse error.LookupFailed;
    }

    /// Caller owns a non-null result. Interfaces and Object have no superclass.
    pub fn getSuperclass(env: *Env, cls: Object) Error!?Object {
        try env.check();
        const result = env.functions.GetSuperclass(env, cls);
        try env.check();
        return result;
    }

    /// JNI parameter order: instances of from can be cast to to.
    pub fn isAssignableFrom(env: *Env, from: Object, to: Object) bool {
        return env.functions.IsAssignableFrom(env, from, to) != 0;
    }

    /// Borrows UTF-16 code units during the call. Returns an owned local.
    pub fn newString(env: *Env, chars: []const u16) Error!String.Ref {
        try env.check();
        const result = env.functions.NewString(env, chars.ptr, try size(chars.len));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    pub fn getStringLength(env: *Env, str: anytype) Error!i32 {
        try env.check();
        const n = env.functions.GetStringLength(env, checked(String, str));
        try env.check();
        return n;
    }

    /// Borrowed UTF-16 units, including embedded zeroes. Always release once.
    pub fn getStringChars(env: *Env, str: anytype) Error![]const u16 {
        const n = try env.getStringLength(str);
        const ptr = env.functions.GetStringChars(env, checked(String, str), null);
        try env.check();
        return (ptr orelse return error.AllocationFailed)[0..@intCast(n)];
    }

    pub fn releaseStringChars(env: *Env, str: anytype, chars: []const u16) void {
        env.functions.ReleaseStringChars(env, checked(String, str), chars.ptr);
    }

    pub fn getStringUTFLength(env: *Env, str: anytype) Error!i32 {
        try env.check();
        const n = env.functions.GetStringUTFLength(env, checked(String, str));
        try env.check();
        return n;
    }

    /// Borrowed JNI modified UTF-8. Release using the original slice.
    pub fn getStringUTFChars(env: *Env, str: anytype) Error![]const u8 {
        const n = try env.getStringUTFLength(str);
        if (n < 0) return error.InvalidLength;
        const ptr = env.functions.GetStringUTFChars(env, checked(String, str), null);
        try env.check();
        return (ptr orelse return error.AllocationFailed)[0..@intCast(n)];
    }

    pub fn releaseStringUTFChars(env: *Env, str: anytype, bytes: []const u8) void {
        env.functions.ReleaseStringUTFChars(env, checked(String, str), bytes.ptr);
    }

    /// Copies UTF-16 into caller-provided storage.
    pub fn getStringRegion(env: *Env, str: anytype, start: i32, out: []u16) Error!void {
        try env.check();
        env.functions.GetStringRegion(env, checked(String, str), start, try size(out.len), out.ptr);
        try env.check();
    }

    /// Copies modified UTF-8 for count UTF-16 units. Reserve three bytes per
    /// unit plus one for VMs that write a terminator. No terminator is guaranteed.
    pub fn getStringUTFRegion(env: *Env, str: anytype, start: i32, count: i32, out: []u8) Error!void {
        if (count < 0 or out.len == 0 or (out.len - 1) / 3 < @as(usize, @intCast(count))) return error.InvalidLength;
        try env.check();
        env.functions.GetStringUTFRegion(env, checked(String, str), start, count, out.ptr);
        try env.check();
    }

    fn size(len: usize) Error!i32 {
        return std.math.cast(i32, len) orelse error.InvalidLength;
    }

    fn arrayObject(arr: anytype) Object {
        if (@TypeOf(arr) == Object) return arr;
        const Class = refClass(@TypeOf(arr));
        if (!@hasDecl(Class, "component")) @compileError("Expected a Java array");
        return @ptrCast(arr);
    }

    pub fn getArrayLength(env: *Env, arr: anytype) Error!i32 {
        try env.check();
        const n = env.functions.GetArrayLength(env, arrayObject(arr));
        try env.check();
        return n;
    }

    /// Caller owns the returned local. Element is a class or array namespace.
    pub fn newObjectArray(env: *Env, comptime Element: type, len: i32, initial: anytype) Error!Array(Element).Ref {
        if (len < 0) return error.InvalidLength;
        const cls = try ClassCache(Element).get(env);
        const result = env.functions.NewObjectArray(env, len, cls, nullable(Element, initial));
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    /// Caller owns any non-null local returned by the VM.
    pub fn getObjectArrayElement(env: *Env, arr: anytype, index: i32) Error!?refClass(@TypeOf(arr)).component.Ref {
        try env.check();
        const result = env.functions.GetObjectArrayElement(env, arrayObject(arr), index);
        try env.check();
        return @ptrCast(result);
    }

    pub fn setObjectArrayElement(env: *Env, arr: anytype, index: i32, value: anytype) Error!void {
        const Element = refClass(@TypeOf(arr)).component;
        if (@typeInfo(Element) != .@"struct") @compileError("Expected an object array");
        try env.check();
        env.functions.SetObjectArrayElement(env, arrayObject(arr), index, nullable(Element, value));
        try env.check();
    }

    fn primitive(comptime T: type) []const u8 {
        return switch (T) {
            bool => "Boolean",
            i8 => "Byte",
            u16 => "Char",
            i16 => "Short",
            i32 => "Int",
            i64 => "Long",
            f32 => "Float",
            f64 => "Double",
            else => @compileError("Expected a JNI primitive array element"),
        };
    }

    /// Java boolean arrays store jboolean bytes (0 or 1).
    fn storage(comptime T: type) type {
        return if (T == bool) u8 else T;
    }

    /// Caller owns the returned local reference.
    pub fn newPrimitiveArray(env: *Env, comptime T: type, len: i32) Error!Array(T).Ref {
        if (len < 0) return error.InvalidLength;
        try env.check();
        const result = @field(env.functions.*, "New" ++ primitive(T) ++ "Array")(env, len);
        try env.check();
        return @ptrCast(result orelse return error.AllocationFailed);
    }

    pub fn getArrayRegion(env: *Env, arr: anytype, start: i32, out: []storage(refClass(@TypeOf(arr)).component)) Error!void {
        const T = refClass(@TypeOf(arr)).component;
        try env.check();
        @field(env.functions.*, "Get" ++ primitive(T) ++ "ArrayRegion")(env, arrayObject(arr), start, try size(out.len), out.ptr);
        try env.check();
    }

    pub fn setArrayRegion(env: *Env, arr: anytype, start: i32, input: []const storage(refClass(@TypeOf(arr)).component)) Error!void {
        const T = refClass(@TypeOf(arr)).component;
        try env.check();
        @field(env.functions.*, "Set" ++ primitive(T) ++ "ArrayRegion")(env, arrayObject(arr), start, try size(input.len), input.ptr);
        try env.check();
    }

    /// Borrowed or copied storage. Always release it with the same array.
    pub fn getArrayElements(env: *Env, arr: anytype) Error![]storage(refClass(@TypeOf(arr)).component) {
        const T = refClass(@TypeOf(arr)).component;
        const n = try env.getArrayLength(arr);
        const ptr = @field(env.functions.*, "Get" ++ primitive(T) ++ "ArrayElements")(env, arrayObject(arr), null);
        try env.check();
        return (ptr orelse return error.AllocationFailed)[0..@intCast(n)];
    }

    /// Pass the original slice. For a copied buffer commit requires a later final release.
    pub fn releaseArrayElements(env: *Env, arr: anytype, values: []storage(refClass(@TypeOf(arr)).component), mode: abi.ReleaseMode) void {
        const T = refClass(@TypeOf(arr)).component;
        @field(env.functions.*, "Release" ++ primitive(T) ++ "ArrayElements")(env, arrayObject(arr), values.ptr, @backingInt(mode));
    }

    /// Borrow the method table for registration. Code must outlive registration.
    pub fn registerNatives(env: *Env, cls: Object, methods: []const abi.NativeMethod) Error!void {
        try env.check();
        try env.status(env.functions.RegisterNatives(env, cls, methods.ptr, try size(methods.len)));
    }

    pub fn unregisterNatives(env: *Env, cls: Object) Error!void {
        try env.check();
        try env.status(env.functions.UnregisterNatives(env, cls));
    }

    /// Pair with monitorExit on the same thread.
    pub fn monitorEnter(env: *Env, obj: anytype) Error!void {
        try env.check();
        try env.status(env.functions.MonitorEnter(env, rawRef(obj) orelse return error.LookupFailed));
    }

    /// May run with an exception already pending.
    pub fn monitorExit(env: *Env, obj: anytype) Error!void {
        if (env.functions.MonitorExit(env, rawRef(obj) orelse return error.LookupFailed) != 0) {
            try env.check();
            return error.JniFailure;
        }
    }
};

// JNI declarations adapted to Zig from the Android Open Source Project jni.h.
// Copyright (C) 2006 The Android Open Source Project
// SPDX-License-Identifier: Apache-2.0
// See LICENSE-2.0.txt for license terms.

//! JNI 1.6 C ABI. The field order is part of the ABI, including reserved slots.
//! These raw calls perform no exception checks or reference management.
const std = @import("std");
const builtin = @import("builtin");
const Env = @import("env.zig").Env;
pub const JavaVM = @import("vm.zig").JavaVM;
const Object = @import("types.zig").Object;
const ID = @import("types.zig").ID;
const Value = @import("types.zig").Value;

// C array parameters decay to pointers on SysV x86-64. Android AArch64
// passes a va_list struct by value, even when Zig cannot construct one.
pub const VaList = switch (builtin.cpu.arch) {
    .x86_64 => if (builtin.os.tag == .windows) *u8 else *std.lang.VaListX86_64,
    .aarch64 => if (builtin.os.tag == .linux) std.lang.VaListAarch64 else *u8,
    else => std.lang.VaList,
};

pub const JNIEnv = Env;
pub const jboolean = u8;
pub const jbyte = i8;
pub const jchar = u16;
pub const jshort = i16;
pub const jint = i32;
pub const jlong = i64;
pub const jfloat = f32;
pub const jdouble = f64;
pub const jsize = jint;
pub const jobject = ?Object;
pub const jclass = jobject;
pub const jstring = jobject;
pub const jthrowable = jobject;
pub const jweak = jobject;
pub const jarray = jobject;
pub const jobjectArray = jarray;
pub const jbooleanArray = jarray;
pub const jbyteArray = jarray;
pub const jcharArray = jarray;
pub const jshortArray = jarray;
pub const jintArray = jarray;
pub const jlongArray = jarray;
pub const jfloatArray = jarray;
pub const jdoubleArray = jarray;
pub const jvalue = Value;
pub const jfieldID = ?ID;
pub const jmethodID = ?ID;

pub const JNI_FALSE = 0;
pub const JNI_TRUE = 1;
pub const JNI_OK = 0;
pub const JNI_ERR = -1;
pub const JNI_EDETACHED = -2;
pub const JNI_EVERSION = -3;
pub const JNI_ENOMEM = -4;
pub const JNI_EEXIST = -5;
pub const JNI_EINVAL = -6;
pub const JNI_COMMIT = 1;
pub const JNI_ABORT = 2;
pub const JNI_VERSION_1_1 = 0x00010001;
pub const JNI_VERSION_1_2 = 0x00010002;
pub const JNI_VERSION_1_4 = 0x00010004;
pub const JNI_VERSION_1_6 = 0x00010006;

pub const JNINativeMethod = NativeMethod;
pub const JavaVMAttachArgs = AttachArgs;
pub const JavaVMOption = VMOption;
pub const JavaVMInitArgs = VMInitArgs;
pub const jobjectRefType = RefType;

pub const RefType = enum(i32) { invalid, local, global, weak_global };
pub const NativeMethod = extern struct {
    name: [*:0]const u8,
    signature: [*:0]const u8,
    fnPtr: *const anyopaque,
};
pub const AttachArgs = extern struct {
    version: i32,
    name: ?[*:0]const u8 = null,
    group: ?Object = null,
};
pub const VMOption = extern struct {
    optionString: [*:0]const u8,
    extraInfo: ?*anyopaque = null,
};
pub const VMInitArgs = extern struct {
    version: i32,
    nOptions: i32 = 0,
    options: ?[*]VMOption = null,
    ignoreUnrecognized: u8 = 0,
};

// Optional Invocation API symbols supplied by a host JVM. Android already
// supplies its VM and does not support creating a second one.
pub extern fn JNI_GetDefaultJavaVMInitArgs(*VMInitArgs) callconv(.c) i32;
pub extern fn JNI_CreateJavaVM(*?*JavaVM, *?*Env, *VMInitArgs) callconv(.c) i32;
pub extern fn JNI_GetCreatedJavaVMs(?[*]*JavaVM, i32, *i32) callconv(.c) i32;

pub const JNINativeInterface = extern struct {
    reserved0: ?*anyopaque,
    reserved1: ?*anyopaque,
    reserved2: ?*anyopaque,
    reserved3: ?*anyopaque,

    GetVersion: *const fn (*Env) callconv(.c) i32,
    DefineClass: *const fn (*Env, ?[*:0]const u8, ?Object, [*]const i8, i32) callconv(.c) ?Object,
    FindClass: *const fn (*Env, [*:0]const u8) callconv(.c) ?Object,
    FromReflectedMethod: *const fn (*Env, Object) callconv(.c) ?ID,
    FromReflectedField: *const fn (*Env, Object) callconv(.c) ?ID,
    ToReflectedMethod: *const fn (*Env, Object, ID, u8) callconv(.c) ?Object,
    GetSuperclass: *const fn (*Env, Object) callconv(.c) ?Object,
    IsAssignableFrom: *const fn (*Env, Object, Object) callconv(.c) u8,
    ToReflectedField: *const fn (*Env, Object, ID, u8) callconv(.c) ?Object,

    Throw: *const fn (*Env, Object) callconv(.c) i32,
    ThrowNew: *const fn (*Env, Object, ?[*:0]const u8) callconv(.c) i32,
    ExceptionOccurred: *const fn (*Env) callconv(.c) ?Object,
    ExceptionDescribe: *const fn (*Env) callconv(.c) void,
    ExceptionClear: *const fn (*Env) callconv(.c) void,
    FatalError: *const fn (*Env, [*:0]const u8) callconv(.c) void,

    PushLocalFrame: *const fn (*Env, i32) callconv(.c) i32,
    PopLocalFrame: *const fn (*Env, ?Object) callconv(.c) ?Object,
    NewGlobalRef: *const fn (*Env, Object) callconv(.c) ?Object,
    DeleteGlobalRef: *const fn (*Env, Object) callconv(.c) void,
    DeleteLocalRef: *const fn (*Env, ?Object) callconv(.c) void,
    IsSameObject: *const fn (*Env, ?Object, ?Object) callconv(.c) u8,
    NewLocalRef: *const fn (*Env, ?Object) callconv(.c) ?Object,
    EnsureLocalCapacity: *const fn (*Env, i32) callconv(.c) i32,

    AllocObject: *const fn (*Env, Object) callconv(.c) ?Object,
    NewObject: *const fn (*Env, Object, ID, ...) callconv(.c) ?Object,
    NewObjectV: *const fn (*Env, Object, ID, VaList) callconv(.c) ?Object,
    NewObjectA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) ?Object,
    GetObjectClass: *const fn (*Env, Object) callconv(.c) ?Object,
    IsInstanceOf: *const fn (*Env, ?Object, Object) callconv(.c) u8,
    GetMethodID: *const fn (*Env, Object, [*:0]const u8, [*:0]const u8) callconv(.c) ?ID,

    CallObjectMethod: *const fn (*Env, Object, ID, ...) callconv(.c) ?Object,
    CallObjectMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) ?Object,
    CallObjectMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) ?Object,
    CallBooleanMethod: *const fn (*Env, Object, ID, ...) callconv(.c) u8,
    CallBooleanMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) u8,
    CallBooleanMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) u8,
    CallByteMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i8,
    CallByteMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i8,
    CallByteMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i8,
    CallCharMethod: *const fn (*Env, Object, ID, ...) callconv(.c) u16,
    CallCharMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) u16,
    CallCharMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) u16,
    CallShortMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i16,
    CallShortMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i16,
    CallShortMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i16,
    CallIntMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i32,
    CallIntMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i32,
    CallIntMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i32,
    CallLongMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i64,
    CallLongMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i64,
    CallLongMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i64,
    CallFloatMethod: *const fn (*Env, Object, ID, ...) callconv(.c) f32,
    CallFloatMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) f32,
    CallFloatMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) f32,
    CallDoubleMethod: *const fn (*Env, Object, ID, ...) callconv(.c) f64,
    CallDoubleMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) f64,
    CallDoubleMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) f64,
    CallVoidMethod: *const fn (*Env, Object, ID, ...) callconv(.c) void,
    CallVoidMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) void,
    CallVoidMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) void,

    CallNonvirtualObjectMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) ?Object,
    CallNonvirtualObjectMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) ?Object,
    CallNonvirtualObjectMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) ?Object,
    CallNonvirtualBooleanMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) u8,
    CallNonvirtualBooleanMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) u8,
    CallNonvirtualBooleanMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) u8,
    CallNonvirtualByteMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) i8,
    CallNonvirtualByteMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) i8,
    CallNonvirtualByteMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) i8,
    CallNonvirtualCharMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) u16,
    CallNonvirtualCharMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) u16,
    CallNonvirtualCharMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) u16,
    CallNonvirtualShortMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) i16,
    CallNonvirtualShortMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) i16,
    CallNonvirtualShortMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) i16,
    CallNonvirtualIntMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) i32,
    CallNonvirtualIntMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) i32,
    CallNonvirtualIntMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) i32,
    CallNonvirtualLongMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) i64,
    CallNonvirtualLongMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) i64,
    CallNonvirtualLongMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) i64,
    CallNonvirtualFloatMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) f32,
    CallNonvirtualFloatMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) f32,
    CallNonvirtualFloatMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) f32,
    CallNonvirtualDoubleMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) f64,
    CallNonvirtualDoubleMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) f64,
    CallNonvirtualDoubleMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) f64,
    CallNonvirtualVoidMethod: *const fn (*Env, Object, Object, ID, ...) callconv(.c) void,
    CallNonvirtualVoidMethodV: *const fn (*Env, Object, Object, ID, VaList) callconv(.c) void,
    CallNonvirtualVoidMethodA: *const fn (*Env, Object, Object, ID, ?[*]const Value) callconv(.c) void,

    GetFieldID: *const fn (*Env, Object, [*:0]const u8, [*:0]const u8) callconv(.c) ?ID,
    GetObjectField: *const fn (*Env, Object, ID) callconv(.c) ?Object,
    GetBooleanField: *const fn (*Env, Object, ID) callconv(.c) u8,
    GetByteField: *const fn (*Env, Object, ID) callconv(.c) i8,
    GetCharField: *const fn (*Env, Object, ID) callconv(.c) u16,
    GetShortField: *const fn (*Env, Object, ID) callconv(.c) i16,
    GetIntField: *const fn (*Env, Object, ID) callconv(.c) i32,
    GetLongField: *const fn (*Env, Object, ID) callconv(.c) i64,
    GetFloatField: *const fn (*Env, Object, ID) callconv(.c) f32,
    GetDoubleField: *const fn (*Env, Object, ID) callconv(.c) f64,
    SetObjectField: *const fn (*Env, Object, ID, ?Object) callconv(.c) void,
    SetBooleanField: *const fn (*Env, Object, ID, u8) callconv(.c) void,
    SetByteField: *const fn (*Env, Object, ID, i8) callconv(.c) void,
    SetCharField: *const fn (*Env, Object, ID, u16) callconv(.c) void,
    SetShortField: *const fn (*Env, Object, ID, i16) callconv(.c) void,
    SetIntField: *const fn (*Env, Object, ID, i32) callconv(.c) void,
    SetLongField: *const fn (*Env, Object, ID, i64) callconv(.c) void,
    SetFloatField: *const fn (*Env, Object, ID, f32) callconv(.c) void,
    SetDoubleField: *const fn (*Env, Object, ID, f64) callconv(.c) void,

    GetStaticMethodID: *const fn (*Env, Object, [*:0]const u8, [*:0]const u8) callconv(.c) ?ID,
    CallStaticObjectMethod: *const fn (*Env, Object, ID, ...) callconv(.c) ?Object,
    CallStaticObjectMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) ?Object,
    CallStaticObjectMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) ?Object,
    CallStaticBooleanMethod: *const fn (*Env, Object, ID, ...) callconv(.c) u8,
    CallStaticBooleanMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) u8,
    CallStaticBooleanMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) u8,
    CallStaticByteMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i8,
    CallStaticByteMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i8,
    CallStaticByteMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i8,
    CallStaticCharMethod: *const fn (*Env, Object, ID, ...) callconv(.c) u16,
    CallStaticCharMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) u16,
    CallStaticCharMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) u16,
    CallStaticShortMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i16,
    CallStaticShortMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i16,
    CallStaticShortMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i16,
    CallStaticIntMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i32,
    CallStaticIntMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i32,
    CallStaticIntMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i32,
    CallStaticLongMethod: *const fn (*Env, Object, ID, ...) callconv(.c) i64,
    CallStaticLongMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) i64,
    CallStaticLongMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) i64,
    CallStaticFloatMethod: *const fn (*Env, Object, ID, ...) callconv(.c) f32,
    CallStaticFloatMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) f32,
    CallStaticFloatMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) f32,
    CallStaticDoubleMethod: *const fn (*Env, Object, ID, ...) callconv(.c) f64,
    CallStaticDoubleMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) f64,
    CallStaticDoubleMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) f64,
    CallStaticVoidMethod: *const fn (*Env, Object, ID, ...) callconv(.c) void,
    CallStaticVoidMethodV: *const fn (*Env, Object, ID, VaList) callconv(.c) void,
    CallStaticVoidMethodA: *const fn (*Env, Object, ID, ?[*]const Value) callconv(.c) void,

    GetStaticFieldID: *const fn (*Env, Object, [*:0]const u8, [*:0]const u8) callconv(.c) ?ID,
    GetStaticObjectField: *const fn (*Env, Object, ID) callconv(.c) ?Object,
    GetStaticBooleanField: *const fn (*Env, Object, ID) callconv(.c) u8,
    GetStaticByteField: *const fn (*Env, Object, ID) callconv(.c) i8,
    GetStaticCharField: *const fn (*Env, Object, ID) callconv(.c) u16,
    GetStaticShortField: *const fn (*Env, Object, ID) callconv(.c) i16,
    GetStaticIntField: *const fn (*Env, Object, ID) callconv(.c) i32,
    GetStaticLongField: *const fn (*Env, Object, ID) callconv(.c) i64,
    GetStaticFloatField: *const fn (*Env, Object, ID) callconv(.c) f32,
    GetStaticDoubleField: *const fn (*Env, Object, ID) callconv(.c) f64,
    SetStaticObjectField: *const fn (*Env, Object, ID, ?Object) callconv(.c) void,
    SetStaticBooleanField: *const fn (*Env, Object, ID, u8) callconv(.c) void,
    SetStaticByteField: *const fn (*Env, Object, ID, i8) callconv(.c) void,
    SetStaticCharField: *const fn (*Env, Object, ID, u16) callconv(.c) void,
    SetStaticShortField: *const fn (*Env, Object, ID, i16) callconv(.c) void,
    SetStaticIntField: *const fn (*Env, Object, ID, i32) callconv(.c) void,
    SetStaticLongField: *const fn (*Env, Object, ID, i64) callconv(.c) void,
    SetStaticFloatField: *const fn (*Env, Object, ID, f32) callconv(.c) void,
    SetStaticDoubleField: *const fn (*Env, Object, ID, f64) callconv(.c) void,

    NewString: *const fn (*Env, [*]const u16, i32) callconv(.c) ?Object,
    GetStringLength: *const fn (*Env, Object) callconv(.c) i32,
    GetStringChars: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]const u16,
    ReleaseStringChars: *const fn (*Env, Object, [*]const u16) callconv(.c) void,
    NewStringUTF: *const fn (*Env, [*:0]const u8) callconv(.c) ?Object,
    GetStringUTFLength: *const fn (*Env, Object) callconv(.c) i32,
    GetStringUTFChars: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]const u8,
    ReleaseStringUTFChars: *const fn (*Env, Object, [*]const u8) callconv(.c) void,

    GetArrayLength: *const fn (*Env, Object) callconv(.c) i32,
    NewObjectArray: *const fn (*Env, i32, Object, ?Object) callconv(.c) ?Object,
    GetObjectArrayElement: *const fn (*Env, Object, i32) callconv(.c) ?Object,
    SetObjectArrayElement: *const fn (*Env, Object, i32, ?Object) callconv(.c) void,

    NewBooleanArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewByteArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewCharArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewShortArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewIntArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewLongArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewFloatArray: *const fn (*Env, i32) callconv(.c) ?Object,
    NewDoubleArray: *const fn (*Env, i32) callconv(.c) ?Object,

    GetBooleanArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]u8,
    GetByteArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]i8,
    GetCharArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]u16,
    GetShortArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]i16,
    GetIntArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]i32,
    GetLongArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]i64,
    GetFloatArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]f32,
    GetDoubleArrayElements: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]f64,

    ReleaseBooleanArrayElements: *const fn (*Env, Object, [*]u8, i32) callconv(.c) void,
    ReleaseByteArrayElements: *const fn (*Env, Object, [*]i8, i32) callconv(.c) void,
    ReleaseCharArrayElements: *const fn (*Env, Object, [*]u16, i32) callconv(.c) void,
    ReleaseShortArrayElements: *const fn (*Env, Object, [*]i16, i32) callconv(.c) void,
    ReleaseIntArrayElements: *const fn (*Env, Object, [*]i32, i32) callconv(.c) void,
    ReleaseLongArrayElements: *const fn (*Env, Object, [*]i64, i32) callconv(.c) void,
    ReleaseFloatArrayElements: *const fn (*Env, Object, [*]f32, i32) callconv(.c) void,
    ReleaseDoubleArrayElements: *const fn (*Env, Object, [*]f64, i32) callconv(.c) void,

    GetBooleanArrayRegion: *const fn (*Env, Object, i32, i32, [*]u8) callconv(.c) void,
    GetByteArrayRegion: *const fn (*Env, Object, i32, i32, [*]i8) callconv(.c) void,
    GetCharArrayRegion: *const fn (*Env, Object, i32, i32, [*]u16) callconv(.c) void,
    GetShortArrayRegion: *const fn (*Env, Object, i32, i32, [*]i16) callconv(.c) void,
    GetIntArrayRegion: *const fn (*Env, Object, i32, i32, [*]i32) callconv(.c) void,
    GetLongArrayRegion: *const fn (*Env, Object, i32, i32, [*]i64) callconv(.c) void,
    GetFloatArrayRegion: *const fn (*Env, Object, i32, i32, [*]f32) callconv(.c) void,
    GetDoubleArrayRegion: *const fn (*Env, Object, i32, i32, [*]f64) callconv(.c) void,

    SetBooleanArrayRegion: *const fn (*Env, Object, i32, i32, [*]const u8) callconv(.c) void,
    SetByteArrayRegion: *const fn (*Env, Object, i32, i32, [*]const i8) callconv(.c) void,
    SetCharArrayRegion: *const fn (*Env, Object, i32, i32, [*]const u16) callconv(.c) void,
    SetShortArrayRegion: *const fn (*Env, Object, i32, i32, [*]const i16) callconv(.c) void,
    SetIntArrayRegion: *const fn (*Env, Object, i32, i32, [*]const i32) callconv(.c) void,
    SetLongArrayRegion: *const fn (*Env, Object, i32, i32, [*]const i64) callconv(.c) void,
    SetFloatArrayRegion: *const fn (*Env, Object, i32, i32, [*]const f32) callconv(.c) void,
    SetDoubleArrayRegion: *const fn (*Env, Object, i32, i32, [*]const f64) callconv(.c) void,

    RegisterNatives: *const fn (*Env, Object, [*]const NativeMethod, i32) callconv(.c) i32,
    UnregisterNatives: *const fn (*Env, Object) callconv(.c) i32,
    MonitorEnter: *const fn (*Env, Object) callconv(.c) i32,
    MonitorExit: *const fn (*Env, Object) callconv(.c) i32,
    GetJavaVM: *const fn (*Env, *?*JavaVM) callconv(.c) i32,

    GetStringRegion: *const fn (*Env, Object, i32, i32, [*]u16) callconv(.c) void,
    GetStringUTFRegion: *const fn (*Env, Object, i32, i32, [*]u8) callconv(.c) void,
    GetPrimitiveArrayCritical: *const fn (*Env, Object, ?*u8) callconv(.c) ?*anyopaque,
    ReleasePrimitiveArrayCritical: *const fn (*Env, Object, ?*anyopaque, i32) callconv(.c) void,
    GetStringCritical: *const fn (*Env, Object, ?*u8) callconv(.c) ?[*]const u16,
    ReleaseStringCritical: *const fn (*Env, Object, [*]const u16) callconv(.c) void,

    NewWeakGlobalRef: *const fn (*Env, ?Object) callconv(.c) ?Object,
    DeleteWeakGlobalRef: *const fn (*Env, ?Object) callconv(.c) void,
    ExceptionCheck: *const fn (*Env) callconv(.c) u8,

    NewDirectByteBuffer: *const fn (*Env, [*]u8, i64) callconv(.c) ?Object,
    GetDirectBufferAddress: *const fn (*Env, Object) callconv(.c) ?[*]u8,
    GetDirectBufferCapacity: *const fn (*Env, Object) callconv(.c) i64,
    GetObjectRefType: *const fn (*Env, ?Object) callconv(.c) RefType,
};

pub const JNIInvokeInterface = extern struct {
    reserved0: ?*anyopaque,
    reserved1: ?*anyopaque,
    reserved2: ?*anyopaque,
    DestroyJavaVM: *const fn (*JavaVM) callconv(.c) i32,

    AttachCurrentThread: *const fn (*JavaVM, *?*Env, ?*const AttachArgs) callconv(.c) i32,
    DetachCurrentThread: *const fn (*JavaVM) callconv(.c) i32,
    GetEnv: *const fn (*JavaVM, *?*Env, i32) callconv(.c) i32,
    AttachCurrentThreadAsDaemon: *const fn (*JavaVM, *?*Env, ?*const AttachArgs) callconv(.c) i32,
};

pub const ReleaseMode = enum(i32) { copy_back = 0, commit = 1, abort = 2 };

comptime {
    const word = @sizeOf(usize);
    if (@sizeOf(JNINativeInterface) != 233 * word or @sizeOf(JNIInvokeInterface) != 8 * word)
        @compileError("Unexpected JNI 1.6 table size");
    if (@offsetOf(JNINativeInterface, "GetVersion") != 4 * word or
        @offsetOf(JNINativeInterface, "CallIntMethodA") != 51 * word or
        @offsetOf(JNINativeInterface, "GetJavaVM") != 219 * word or
        @offsetOf(JNINativeInterface, "GetObjectRefType") != 232 * word or
        @offsetOf(JNIInvokeInterface, "GetEnv") != 6 * word)
        @compileError("Unexpected JNI 1.6 slot offset");
}

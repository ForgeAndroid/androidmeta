# androidmeta

Android metadata tools in pure Zig 0.17.1. Combine SDK class files and API history into a shared model for Zig JNI and fasmg bindings. See [DESIGN.md](DESIGN.md) for design notes.

## Zig JNI bindings

The [API 36 module](output/zig/android.zig) is ready to import. It uses Zig
0.17.1 and the standard library. The package exports an `android` module.
When consuming this repository as a Zig dependency, add
`app.root_module.addImport("android", dep.module("android"))` with the
dependency configured for the application's target and optimization mode.
Alternatively, copy the entire `output/zig` tree and use `android.zig` as
the module root.

```zig
const android = @import("android");
const Paint = android.graphics.Paint;

fn makePaint(env: *android.jni.Env) !Paint.Ref {
    const paint = try Paint.new.none(env);
    errdefer env.deleteLocalRef(paint);
    try Paint.setColor.int(env, paint, android.graphics.Color.RED);
    try Paint.setAntiAlias(env, paint, true);
    try Paint.setStrokeWidth(env, paint, 2.5);
    return paint;
}
```

Compile [a native entry point](examples/paint.zig) for Android ARM64 from
the repository root. The Java declaration is
`static native void paintRed(android.graphics.Paint paint)` in `app.hello.Main`.

```sh
zig build-lib -dynamic -O ReleaseSmall -target aarch64-linux-android \
  --dep android -Mroot=examples/paint.zig -Mandroid=output/zig/android.zig \
  -femit-bin=libpaint.so
```

The generator emits a declaration per JVM method. A comptime factory decodes
its descriptor into a typed Zig function. The shared runtime dispatches
through the JNI function table using the fixed-argument `A` variants.

- Constructors and static calls take `env` first. Instance calls also take a
  non-null receiver. Constructors return `Class.Ref`. Object arguments accept
  compatible references, optional references and `null`. Object results are
  optional, e.g. `?android.java.lang.String.Ref` or `?android.jni.Array(i8).Ref`
  for a Java byte array.
- Use `try android.os.Build.VERSION.SDK_INT.get(env)` for static fields
  and `try android.graphics.Rect.left.set(env, rect, 10)` for writable fields.
  JVM constants are Zig values. String constants are modified UTF-8 bytes.
  Use `try env.newStringUTF(text)` to create a Java string.
- Use the current thread's environment and a class loader that can resolve
  the declaring class. The runtime caches class references and member IDs
  across calls and threads. It never retains the thread's environment.
  Release returned local references with `env.deleteLocalRef(obj)` when
  finished, especially in loops. Java exceptions remain pending on
  `error.JavaException`. Return to Java or handle the exception before
  calling more JNI functions.
- Use `android.java.lang.String` for Java packages and the declaring class
  for inherited members. Nested classes use dots. Overloads follow the
  same naming rules as fasmg. Zig keywords are quoted, e.g. `Animator.@"resume"`.
- Classes expose `jni_name` and `jni_api`. Runtime fields expose `.api`.
  A root module may define `pub fn androidApiCheck(owner: [:0]const u8,
  name: [:0]const u8, desc: [:0]const u8, api: android.jni.Api) void`.
  The runtime invokes it at compile time for methods and field accessors.
  No device version checks are performed automatically. Inline constants
  carry version comments.

### Minimum Android API

Pass the application's minimum API level to the dependency in `build.zig`:

```zig
const sdk = b.option(u32, "min_sdk", "Minimum Android API") orelse 26;
const dep = b.dependency("androidmeta", .{
    .target = target,
    .optimize = optimize,
    .min_sdk = sdk,
});
app.root_module.addImport("android", dep.module("android"));
```

With this setup, `zig build -Dmin_sdk=26` rejects a call to
`View.setRenderEffect` (API 31). Omitting the dependency option disables the
check. Standalone copies also default to disabled. The selected value is
available as `android.jni.min_sdk`. Keep it in sync with your manifest.

The check runs at comptime for generated constructors, methods and field
accessors with known availability. It rejects APIs introduced after the
minimum or removed by that level. It does not inspect inline constants,
infer runtime SDK guards, evaluate extension SDKs or change the manifest.
For a custom policy, omit the option and use `androidApiCheck` above.

### Typed JNI references

Each class exports its direct superclass as a Zig type (`null` for
`java.lang.Object`) and its direct interfaces as a tuple of types.
For example, `android.widget.Button.super == android.widget.TextView`.
Use `android.jni.isAssignable(From, To)` to check the entire hierarchy.
Generated methods and fields do this at comptime, including for arrays.

```zig
fn makeButton(env: *android.jni.Env, context: android.content.Context.Ref) !android.widget.Button.Ref {
    const button = try android.widget.Button.new.Context(env, context);
    errdefer env.deleteLocalRef(button);
    const text = try env.newStringUTF("OK");
    defer env.deleteLocalRef(text);
    try android.widget.Button.super.setText.CharSequence(env, button, text);
    try android.view.View.setVisibility(env, button, android.view.View.VISIBLE);
    return button; // The caller owns the local reference.
}
```

Use `jni.Object` for a raw receiver or argument when you can guarantee its
Java class and lifetime. You can erase the type of an existing reference
without creating a new JNI reference.

```zig
const raw: android.jni.Object = @ptrCast(button);
try android.widget.Button.super.setText.CharSequence(env, raw, text);
```

Only the raw reference skips the class check. Passing an incompatible handle
can crash the VM. Nullable arguments also accept `?jni.Object`. Unwrap an
optional receiver before the call. Return types stay typed.

### Runtime type checks

Use `try env.isInstanceOf(Button, obj)` for a boolean test. If you need the
typed reference, `cast` performs the check itself. Both accept raw or typed
references, including optionals, and use the cached target class.

```zig
fn showButton(env: *android.jni.Env, obj: ?android.jni.Object) !void {
    const Button = android.widget.Button;
    const button = try env.cast(Button, obj) orelse return;
    try Button.super.super.setVisibility(env, button, android.view.View.VISIBLE);
}
```

For null or incompatible inputs, `isInstanceOf` returns `false` and `cast`
returns `null`. JNI errors propagate separately. Classes, interfaces and
arrays such as `android.jni.Array(i8)` are valid targets. A successful cast
borrows the original handle and shares its lifetime. Release it only once.

### JNI 1.6 function tables

The pure Zig runtime exposes all 229 JNI 1.6 environment functions and
five VM functions through named fields. No C headers or translation step
are required. The raw calls follow the JNI specification. Pass the receiver
explicitly, check pending exceptions and manage reference lifetimes yourself.

```zig
const version = env.functions.GetVersion(env);
const pending = env.functions.ExceptionCheck(env) != 0;
```

The generated bindings select named `A` calls at comptime. They use
`jni.Value` arrays, avoiding platform differences in C varargs. The raw
table also provides variadic and `V` functions, reflection, monitors,
critical access, nonvirtual calls and native registration. Pass a matching
platform `va_list` to `V` calls. Never block or make other JNI calls while
holding a critical pointer. Always pair it with its matching release.

The public entry point is `android.jni`. The implementation is split into
[ABI](src/gen/jni/abi.zig), [types](src/gen/jni/types.zig),
[environment](src/gen/jni/env.zig), [VM](src/gen/jni/vm.zig),
[cache](src/gen/jni/cache.zig) and [bindings](src/gen/jni/bindings.zig).
Custom mock tables now use `jni.abi.JNINativeInterface` and
`jni.abi.JNIInvokeInterface` with named function pointers.

### Strings, arrays and reference frames

```zig
fn example(env: *android.jni.Env) !void {
    try env.pushLocalFrame(8);
    defer _ = env.popLocalFrame(null);

    const text = try env.newString(&.{ 'A', 0, 'B' });
    const units = try env.getStringChars(text);
    defer env.releaseStringChars(text, units);

    const arr = try env.newPrimitiveArray(i32, 3);
    try env.setArrayRegion(arr, 0, &.{ 10, 20, 30 });
    var data: [3]i32 = undefined;
    try env.getArrayRegion(arr, 0, &data);

    const names = try env.newObjectArray(android.java.lang.String, 2, null);
    try env.setObjectArrayElement(names, 1, text);
}
```

`newString` takes UTF-16. The `UTF` functions use JNI modified UTF-8.
Release borrowed string slices with the matching release function before
deleting the reference or popping its frame. Array regions copy into or
out of caller storage. For `getArrayElements`, release the original slice
with `.copy_back` for normal use. Java boolean arrays use bytes 0 and 1.
Use `newLocalRef` to promote a weak global before accessing the object.
A collected weak reference yields null. Release the weak handle separately.

### Native threads and global references

Share the borrowed `*jni.JavaVM` returned by `try env.getJavaVM()` between
threads. Each thread obtains its own environment. For example:

```zig
fn now(vm: *android.jni.JavaVM) !i64 {
    const previous = try vm.getEnv();
    const env = previous orelse try vm.attachCurrentThread();
    defer if (previous == null) vm.detachCurrentThread() catch @panic("JNI detach failed");
    return android.java.lang.System.currentTimeMillis(env);
}
```

`getEnv` requests JNI 1.6 and returns null on a detached thread.
`attachCurrentThreadAsDaemon` is also available. Always detach native threads
you attach before they exit. Handle any pending exception before detaching.
A native thread may need an application class loader to resolve app classes.

Use `const global = try env.newGlobalRef(local)` before handing an object to
another thread. Release it once with `env.deleteGlobalRef(global)` after all
users finish. Use `env.isSameObject(local, global)` to compare identity.
Delete local references in long-running native threads, including in loops.

### Exceptions and direct buffers

`env.exceptionOccurred()` returns an owned local Throwable reference and
leaves the exception pending. Call `env.exceptionClear()` before normal JNI
work. `env.exceptionDescribe()` prints and clears the exception. Successful
`try env.throw(ex)` and `try env.throwNew(ExceptionClass, message)` leave a
pending exception for Java. Return to Java after cleanup. Messages use JNI
modified UTF-8. `env.getVersion()` reports the JNI version.

`try env.newDirectByteBuffer(memory)` exposes a writable Zig byte slice as
a Java ByteBuffer. Keep the backing memory alive and stable until every Java
and native user is done, even if the local buffer reference has been deleted.
`try env.getDirectBufferAddress(buffer)` returns the borrowed base address
or null. Respect read-only buffers. `try env.getDirectBufferCapacity(buffer)`
returns elements or -1 when unavailable. For ByteBuffer the unit is bytes.
Neither operation accounts for position or limit.

### JNI cache lifetime

Each class gets one strong JNI global reference on first use. Each method
overload and field has its own ID slot. Reads and writes of a field share
that slot. Concurrent initializers may perform duplicate lookups, but only
one result is published and redundant global references are released.
Failed lookups are retried. The cache uses static storage and no Zig heap.

Use one JVM and one class identity per owner for the lifetime of the cache.
Global references keep classes and their loaders alive. Before changing
loaders, unloading the library or destroying the JVM, stop all binding
calls and call `android.jni.clearCache(env)` on an attached thread of the
same VM. No binding calls or other resets may overlap this operation.
The next call initializes its entries again. A library that lives for
the entire Android process can retain the platform classes until exit.

### Regenerate or test

```sh
platform="$ANDROID_HOME/platforms/android-36"
zig build jni -- "$platform/android.jar" "$platform/data/api-versions.xml"
```

An optional third argument selects a different output directory. Use a
fresh directory when switching SDKs. The generator copies the handwritten
runtime from `src/gen/jni.zig` and `src/gen/jni/` and emits the arity adapters, package indexes
and bindings. Edit the sources and regenerate to change the checked-in files.

Run `zig build test` offline. To check real JNI calls on Linux with a JDK,
run the following optional smoke test. It uses standard Java classes only.

```sh
mkdir -p zig-out/jvm
javac -d zig-out/jvm tests/jni/Smoke.java
zig build-lib -dynamic -lc --dep android -Mroot=tests/jni/smoke.zig \
  -Mandroid=output/zig/android.zig -femit-bin=zig-out/jvm/smoke.so
java -Xcheck:jni -cp zig-out/jvm Smoke "$PWD/zig-out/jvm/smoke.so"
```

To test VM creation, enumeration and destruction on Linux, set
`JAVA_HOME` to the JDK directory and run the standalone invocation test.
Android provides its own VM and does not need this step.

```sh
jvm="$JAVA_HOME/lib/server"
zig build-exe -lc -L"$jvm" -ljvm -rpath "$jvm" --dep android \
  -Mroot=tests/jni/invoke.zig -Mandroid=output/zig/android.zig \
  -femit-bin=zig-out/jvm/invoke
zig-out/jvm/invoke
```

### Benchmark JNI calls

Run with the same host JVM and CPU affinity for both builds. The loop is
inside Zig. Each sample performs one million JNI calls, validates the sum
and excludes JVM startup. Two warm-ups precede seven timed samples per case.
Use a separate Java process for each library and leave JNI diagnostics off
during timing.

```sh
mkdir -p zig-out/jvm
javac -d zig-out/jvm tests/jni/Bench.java
git archive 4fb8a22 output/zig | tar -x -C zig-out/jvm
for variant in before after; do
    bindings=output/zig
    if [ "$variant" = before ]; then bindings=zig-out/jvm/output/zig; fi
    zig build-lib -dynamic -O ReleaseFast --dep android -Mroot=tests/jni/bench.zig \
      -Mandroid="$bindings/android.zig" -femit-bin="zig-out/jvm/$variant.so"
    java -cp zig-out/jvm Bench "$PWD/zig-out/jvm/$variant.so"
done
```

Reference run on Linux x86-64, OpenJDK 21.0.13, Zig 0.17.1 ReleaseFast,
pinned to one CPU. Median milliseconds per million calls across two runs
in opposite order (14 samples per variant). Android ART may differ.

| Call | Before | Cached |
| --- | ---: | ---: |
| String.length() | 277.35 | 57.97 |
| Math.abs(int) | 283.03 | 57.07 |
| StreamTokenizer.ttype read | 334.37 | 17.03 |

## Generate fasmg bindings for forgedex

The [Android API 36 bindings](output/fasmg/) are checked in and ready to use
with forgedex. Regeneration is optional.

Use matching inputs from the same SDK platform. Zig 0.17.1 writes one
include per package and a top-level `android.inc` under `output/fasmg/`.
Keep the directory tree together when copying it to a project.

```sh
platform="$ANDROID_HOME/platforms/android-36"
zig build fasmg -- "$platform/android.jar" "$platform/data/api-versions.xml"
```

For the full SDK, include `android.inc` once at global scope after
`forgedex.inc`. Paths in the index are relative to that file. Keep the
usual instructions, register order and `dex_lists`.

```asm
include 'forgedex.inc'
include 'android.inc'

; Inside a method with a TextView in v0
const v1, android.graphics.Color.BLUE.value
invoke_virtual android.widget.TextView.setTextColor.int, v0, v1
```

For faster assembly, replace `include 'android.inc'` with only the packages
you reference. For example, the two instructions above need these files.

```asm
include 'android/graphics.inc'
include 'android/widget.inc'
```

Each package is independent. A type mentioned only in a JVM descriptor
needs no include. Nested classes stay in the same file as their owners.
Subpackages have separate files such as `android/graphics/drawable.inc`.
Use `android/_root.inc` for `android.R` and `android.Manifest`. Include each
file once. Mixing the full index and individual files duplicates definitions.

To choose a different output directory, pass it as the third argument.
Use a separate directory per SDK. The index is regenerated on every run,
but older package files are left on disk. For a standalone file containing
everything, pass a destination ending in `.inc` instead.

```sh
zig build fasmg -- "$platform/android.jar" "$platform/data/api-versions.xml" output/api36
zig build fasmg -- "$platform/android.jar" "$platform/data/api-versions.xml" output/standalone.inc
```

Build [the complete DEX example](examples/hello.asm) from the repository root
with fasmg on PATH. The example reads the device API level into a TextView.

```sh
INCLUDE=/path/to/forgedex fasmg examples/hello.asm output/fasmg/classes.dex
```

- A class symbol such as `android.graphics.Bitmap.Config` holds its JVM
  descriptor, preserving the nested-class `$` in the string.
- A method symbol holds the complete forgedex reference, including the
  original method name, parameter descriptors and return type.
- A field symbol such as `android.os.Build.VERSION.SDK_INT` holds a field
  reference. Register it with `deffield` in a macro passed to `dex_lists`
  before using it with `sget`, `iget` or another field instruction.
- For a JVM ConstantValue, `.value` provides an inline literal and needs no
  field registration. Floating-point literals use IEEE bit patterns. Strings
  retain modified UTF-8 bytes. The generator rejects embedded line breaks
  and unsupported identifier characters instead of emitting broken source.
- Names are scoped to the declaring class. Use the class that declares an
  inherited method. The include defines symbols only. Unused definitions
  do not add entries to the DEX pools.

### Optional platform warnings

Supply an output directory or file and a minimum platform API level to
emit fasmg `if used` checks. For example, to target API 21, run

```sh
zig build fasmg -- "$platform/android.jar" "$platform/data/api-versions.xml" output/fasmg 21
```

The assembler prints warnings for referenced symbols introduced later.
These are advisory, including for guarded calls and inlined values. They
report known SDK extension alternatives. They do not inspect runtime guards
or enforce a minimum SDK. Unknown versions carry an `API ?` comment.

## Framework attributes for AXML and resources

Both generators read `resources.arsc` from the SDK JAR and match public
attributes against `android.R.attr`. The checked-in API 36 files contain
1,551 public attributes and 1,143 named enum and flag values. The reader
handles framework attribute bags, ID names and staged aliases. It does
not reconstruct `declare-styleable` groups or arbitrary application resources.

For [a layout](examples/layout.asm) or [a manifest](examples/manifest.asm),
include [axml.inc](output/fasmg/axml.inc) after forgedex's `forgeaxml.inc`.
This registers the public names with `defattr`. Keep attributes in ascending
resource ID order within each element, as required by forgeaxml.

```asm
include 'forgeaxml.inc'
include 'output/fasmg/axml.inc'

; Inside an element
android_attr android.attr.gravity, android.attr.gravity.center_horizontal or android.attr.gravity.bottom
android_attr android.attr.orientation, android.attr.orientation.vertical
attr_dp 'padding', 8
android_attr android.attr.layout_width, android.attr.layout_width.match_parent
```

The helper chooses the existing forgeaxml macro for a single supported
format. Enum and flag values use integer encoding. For mixed formats or
units, choose an explicit macro such as `attr_ref`, `attr_dp` or `attr_sp`.
For example, `layout_width` accepts both named integers and dimensions.
The helper does not validate value ranges or check which elements accept an
attribute. Use the directory form of `zig build fasmg` to generate `axml.inc`.

With `forgeres.inc`, include [android/attr.inc](output/fasmg/android/attr.inc)
for numeric constants alone. The full `android.inc` also includes them.
`android.attr.orientation` holds the resource ID, `.name` the XML name,
and `.format` the allowed format mask. The mask is distinct from the
encoded value type. Use `android.format.enum` and `android.format.flags`
to test the corresponding bits.

The [Zig module](output/zig/android/attr.zig) exposes the same values.

```zig
const attr = android.attr;
const orientation_id = attr.orientation.id;
const vertical = attr.orientation.vertical;
const gravity = attr.gravity.center_horizontal | attr.gravity.bottom;
```

Values preserve their 32-bit representation. For a signed dimension sentinel,
use `const width: i32 = @bitCast(attr.layout_width.match_parent);`. The XML
symbol `multi-select` becomes `multi_select` in fasmg and `@"multi-select"` in Zig.

```sh
INCLUDE=/path/to/forgedex fasmg examples/layout.asm /tmp/screen.axml
INCLUDE=/path/to/forgedex fasmg examples/manifest.asm /tmp/AndroidManifest.xml
```

## Shared binding model

Pass both inputs from the same SDK platform to inspect version coverage.

```sh
platform="$ANDROID_HOME/platforms/android-35"
zig build inspect -- "$platform/android.jar" "$platform/data/api-versions.xml"
```

Both Zig JNI and fasmg generators can consume the same model. Given a
seekable JAR file reader and the XML bytes, use the original JVM signature
to select an overload.

```zig
var model = try androidmeta.Model.load(allocator, &reader, xml_bytes);
defer model.deinit();

const view = model.find("android/widget/TextView") orelse return error.UnknownClass;
const color = view.method("setTextColor", "(I)V") orelse return error.UnknownMethod;
const api = color.api orelse return error.UnknownVersion;
std.debug.print("API {d}, argument {s}\n", .{
    api.since, @tagName(color.signature.parameters[0].kind),
});
```

The model owns its data, so the reader and XML can be released after loading.
All lookup results borrow the model. Iterate `model.classes` in JVM name order.
Fields and methods are sorted by name and descriptor. Each class retains its
flags, superclass, interfaces and declared public or protected members.
Synthetic members and bridge methods are skipped. Field constants retain
their original values. Types include array rank and internal object names.

The JAR defines the current declarations. XML-only entries remain in
`model.history`. Methods match on class, name and full descriptor. Fields
match by class and name. Missing version data stays null. For an omitted
instance override the model follows active XML hierarchy edges, selecting
the path with the earliest platform availability. The version cannot predate
the subclass or any edge on that path. Inherited SDK alternatives are limited
to IDs shared along the selected path. `method.source` identifies the XML
owner. Static methods and constructors require a direct match.

### Method names for Zig and fasmg

Use `method.binding_name` as a case-sensitive path relative to the class.
Keep `method.name` and `method.descriptor` for JNI lookup and DEX references.
For example, the two `TextView.setTextColor` methods produce
`setTextColor.int` and `setTextColor.ColorStateList`.

| JVM declaration | Binding path |
| --- | --- |
| `getWidth()I` (single declaration) | `getWidth` |
| `<init>()V` (overloaded) | `new.none` |
| `drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V` | `drawText.String_int_int_float_float_Paint` |
| `drawText([CIIFFLandroid/graphics/Paint;)V` | `drawText.charArray_int_int_float_float_Paint` |
| `format(Ljava/math/BigDecimal;)Ljava/lang/String;` on ICU NumberFormat | `format.java_math_BigDecimal` |

A single declaration uses the base name. Constructors use `new`. Overloads
share a namespace with one entry per parameter list. Arrays append `Array`
per dimension. When short names collide, the resolver adds enclosing types
and then packages to ambiguous arguments, rechecking the group at each step.
The final fallback uses `jvm_` and the full descriptor in hex, including the
return type. `method.qualification` reports which step resolved the name.

Use `{f}` with `method.fmtZigName()` for Zig. This quotes each segment
independently, so fasmg sees `resume` and `union.Rect` where Zig sees
`@"resume"` and `@"union".Rect`. Clashes with fields get a trailing
underscore when available. The reserved `jvm_` prefix handles remaining unsafe names.
Groups are local to the declarations of one class in the input JAR. Adding
an overload in a newer SDK can change the generated path. Run the two-input
`inspect` command to verify uniqueness and see the counts for each step.

Run `zig build test` with Zig 0.17.1. The tests need no Java installation or Android SDK.

## Inspect a JAR

```sh
zig build inspect -- "$ANDROID_HOME/platforms/android-35/android.jar"
```

This counts all declarations, including constructors and synthetic members. The API 35 archive tested here contained 5,977 classes, 30,561 fields and 60,514 methods.

## Library

Use the `androidmeta` module exported by build.zig. For a single class, call
`var class = try androidmeta.ClassFile.parse(allocator, bytes);` and
`defer class.deinit();`. Keep the input bytes alive while using the result.
Names and descriptors retain JVM modified UTF-8 encoding. Attributes are
available as raw bytes. Field constants are also decoded. The reader does
not verify bytecode or resolve references inside opaque attributes.

For archives, see [the inspector](src/inspect.zig). `Jar.walk` reads stored
and deflated class entries in archive order, checks CRC-32 and releases
each class after the callback. Copy anything you need to retain. The default
limit is 16 MiB per uncompressed class, adjustable via `max_class_bytes`.
Multi-release variants are visited individually.

## Read Android API history

```sh
zig build inspect -- "$ANDROID_HOME/platforms/android-35/data/api-versions.xml"
```

Use slash-separated JVM class names. Method lookup takes the same name and
descriptor as `ClassFile.Member`, so overloads stay distinct.

```zig
var db = try androidmeta.ApiVersions.parse(allocator, xml_bytes);
defer db.deinit();
const view = db.classes.get("android/widget/TextView") orelse return error.UnknownClass;
const color = view.method("setTextColor", "(I)V") orelse return error.UnknownMethod;
std.debug.print("Available since API {d}\n", .{color.since});
```

Keep `xml_bytes` alive through `db.deinit()`. Use `view.field(name)` for fields.
The index stores direct declarations and versioned `extends` and `implements`
edges. A missing lookup returns null. Resolving inherited methods requires
walking those edges. The XML includes removed declarations and can omit
overrides, so its totals can differ from a platform JAR.

Members inherit the class introduction level and SDK alternatives when omitted.
An explicit member `since` without `sdks` indicates platform-only availability.
SDK ID 0 denotes the platform. Other IDs refer to `db.sdks`. Deprecation and
removal use the earliest level specified by the class or member.

The reader targets Metalava schema 3 with integer API levels and the five
predefined XML entities. It accepts the SDK's attribute-only format and
rejects unsupported schema versions, DTDs and custom entities.

## License

androidmeta's original code is available under the [MIT License](LICENSE).
The [JNI ABI declarations](src/gen/jni/abi.zig) and their generated copy
are licensed under [Apache 2.0](src/gen/jni/LICENSE-2.0.txt).
See [NOTICE](NOTICE) for attribution and the sources of Android API metadata.

If you copy the bindings separately, include `LICENSE` and `NOTICE`.
For Zig, keep `jni/LICENSE-2.0.txt` alongside `jni/abi.zig`.

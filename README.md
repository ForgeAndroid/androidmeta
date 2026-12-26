# androidmeta

Android metadata tools in pure Zig 0.17.1. The first milestone reads JVM class files and JAR archives on the host. See [DESIGN.md](DESIGN.md) for the planned Android and binding layers.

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

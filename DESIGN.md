# Android metadata design

## Inputs and ownership

Start with an independent JVM reader. Preserve JVM internal names, descriptors, access flags and constant values. Strings in class files use modified UTF-8. Keep those bytes intact until an output format requires conversion. JAR traversal should bound memory per entry and avoid filesystem extraction.

For Android, pair the public android.jar with data/api-versions.xml from the same platform. Join by declaring class, name and descriptor for methods. Track availability, deprecation, removal and extension SDK alternatives. Keep missing information explicit.

Read resources.arsc from the JAR for formats, enums and flags. Resolve staged aliases and check public IDs against android.R.attr. Source XML is useful for declare-styleable groups. The compiled table alone cannot recover them.

## Binding outputs

The fasmg generator writes package files and a relative index at output/fasmg/android.inc. The Zig generator writes output/zig/android.zig and one module per package from the same model. Keep JSON optional. Sort declarations deterministically. Separate JNI runtime code from generated descriptors. Preserve explicit Dalvik instructions and registers in forgedex.

Use qualified class names. For overloaded methods, join parameter names with underscores under the method namespace, as in Canvas.drawText.String_int_int_float_float_Paint. Expand ambiguous types with enclosing classes and then packages. Check the final set for collisions. Preserve raw descriptors independently of this presentation.

## Evidence and next checks

Early experiments outside this repository used API 35. A scan of 5,977 classes found 17 groups with ambiguous short parameter names. Qualifying conflicting types resolved those cases. A resource experiment matched 1,544 public attribute IDs. Treat these as regression targets for that input only.

A fasmg prototype used CALM to queue class includes before dex_file, preserving raycaster DEX bytes. Test qualified names, macro expansion and version warnings before shipping it. The generated Zig JNI wrapper for Paint.setColor(int) built for ARM64 and ran against a desktop JVM test double. Device testing is still needed.

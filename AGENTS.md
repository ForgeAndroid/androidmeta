# Working on androidmeta

Use Zig 0.17.1 and the Zig standard library. Keep the JVM reader independent of Android policy and both code generators. Document borrowed slices and allocation lifetimes on public APIs.

Run `zig fmt --check build.zig src` and `zig build test` after Zig changes. Add small deterministic fixtures for binary formats, including malformed input. Keep SDK downloads and local caches out of git. Distinguish optional platform checks from the offline tests.

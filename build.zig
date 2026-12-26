const std = @import("std");

pub fn build(b: *std.Build) void {
    const module = b.addModule("androidmeta", .{
        .root_source_file = b.path("src/root.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.standardOptimizeOption(.{}),
    });
    const tests = b.addTest(.{ .root_module = module });
    const min_sdk = b.option(u32, "min_sdk", "Minimum Android API level for JNI calls");
    const android = b.addModule("android", .{
        .root_source_file = b.path("output/zig/android.zig"),
        .target = module.resolved_target.?,
        .optimize = module.optimize.?,
    });
    if (min_sdk) |level| {
        if (level == 0) @panic("min_sdk must be positive");
        const options = b.addOptions();
        options.addOption(?u32, "min_sdk", level);
        // Override the standalone fallback without modifying generated sources.
        android.addOptions("androidmeta_options.zig", options);
    }
    const binding_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("tests/bindings.zig"),
        .target = module.resolved_target.?,
        .optimize = module.optimize.?,
        .imports = &.{.{ .name = "android", .module = android }},
    }) });
    const test_step = b.step("test", "Run offline tests");
    test_step.dependOn(&b.addRunArtifact(tests).step);
    test_step.dependOn(&b.addRunArtifact(binding_tests).step);

    const inspect = b.addExecutable(.{
        .name = "inspect",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/inspect.zig"),
            .target = module.resolved_target.?,
            .optimize = module.optimize.?,
        }),
    });
    const run = b.addRunArtifact(inspect);
    run.addPassthruArgs();
    b.step("inspect", "Inspect a JAR, api-versions.xml or both").dependOn(&run.step);

    const fasmg = b.addExecutable(.{
        .name = "androidmeta-fasmg",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/fasmg.zig"),
            .target = b.graph.host,
        }),
    });
    const generate = b.addRunArtifact(fasmg);
    generate.addPassthruArgs();
    b.step("fasmg", "Generate fasmg package includes for forgedex").dependOn(&generate.step);
    const jni = b.addExecutable(.{
        .name = "androidmeta-jni",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/generate_jni.zig"),
            .target = b.graph.host,
        }),
    });
    const bindings = b.addRunArtifact(jni);
    bindings.addPassthruArgs();
    b.step("jni", "Generate Zig JNI bindings").dependOn(&bindings.step);
}

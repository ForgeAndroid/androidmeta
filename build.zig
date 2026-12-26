const std = @import("std");

pub fn build(b: *std.Build) void {
    const module = b.addModule("androidmeta", .{
        .root_source_file = b.path("src/root.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.standardOptimizeOption(.{}),
    });
    const tests = b.addTest(.{ .root_module = module });
    b.step("test", "Run offline parser tests").dependOn(&b.addRunArtifact(tests).step);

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
    b.step("inspect", "Count declarations in a JAR or api-versions.xml").dependOn(&run.step);
}

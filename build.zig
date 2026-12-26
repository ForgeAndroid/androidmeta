const std = @import("std");

pub fn build(b: *std.Build) void {
    const module = b.addModule("androidmeta", .{
        .root_source_file = b.path("src/root.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.standardOptimizeOption(.{}),
    });
    const tests = b.addTest(.{ .root_module = module });
    b.step("test", "Run offline tests").dependOn(&b.addRunArtifact(tests).step);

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
}

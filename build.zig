const std = @import("std");

pub fn build(b: *std.Build) void {
    const module = b.addModule("androidmeta", .{
        .root_source_file = b.path("src/root.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.standardOptimizeOption(.{}),
    });
    const tests = b.addTest(.{ .root_module = module });
    b.step("test", "Run offline parser tests").dependOn(&b.addRunArtifact(tests).step);
}

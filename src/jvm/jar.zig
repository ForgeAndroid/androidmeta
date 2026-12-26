const std = @import("std");
const ClassFile = @import("classfile.zig");

pub const Options = struct {
    max_class_bytes: usize = 16 * 1024 * 1024,
};

/// Visit every .class in central directory order. The caller owns the
/// seekable reader. Path and class are valid only during visit(ctx, path, class).
/// Any parse or visitor error stops iteration.
pub fn walk(allocator: std.mem.Allocator, reader: *std.Io.File.Reader, options: Options, ctx: anytype, comptime visit: anytype) !void {
    var iter = try std.zip.Iterator.init(reader);
    var filename: [std.math.maxInt(u16)]u8 = undefined;
    while (try iter.next()) |entry| {
        const path = try entry.getFilename(reader, &filename, .{});
        if (!std.mem.endsWith(u8, path, ".class")) continue;
        if (entry.uncompressed_size > options.max_class_bytes) return error.ClassTooLarge;
        const data = try allocator.alloc(u8, @intCast(entry.uncompressed_size));
        defer allocator.free(data);
        var writer = std.Io.Writer.fixed(data);
        try entry.extractTo(reader, &writer);
        if (std.hash.Crc32.hash(data) != entry.crc32) return error.InvalidChecksum;
        var class = try ClassFile.parse(allocator, data);
        defer class.deinit();
        try visit(ctx, path, &class);
    }
}

const fixture = @embedFile("sample.zip");

fn check(count: *usize, path: []const u8, class: *const ClassFile) !void {
    try std.testing.expectEqualStrings(if (count.* == 0) "A.class" else "B.class", path);
    try std.testing.expectEqualStrings(path[0..1], class.name);
    count.* += 1;
}

fn runFixture(data: []const u8, options: Options) !usize {
    const io = std.testing.io;
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    try tmp.dir.writeFile(io, .{ .sub_path = "test.jar", .data = data });
    const file = try tmp.dir.openFile(io, "test.jar", .{});
    defer file.close(io);
    var buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &buffer);
    var count: usize = 0;
    try walk(std.testing.allocator, &reader, options, &count, check);
    return count;
}

test "stored and deflated classes, ignoring resources" {
    try std.testing.expectEqual(2, try runFixture(fixture, .{}));
}

test "size cap and corrupt stored data" {
    try std.testing.expectError(error.ClassTooLarge, runFixture(fixture, .{ .max_class_bytes = 1 }));
    var bad = fixture.*;
    bad[30 + "A.class".len] ^= 1;
    try std.testing.expectError(error.InvalidChecksum, runFixture(&bad, .{}));
}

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
        const data = try extract(allocator, reader, entry);
        defer allocator.free(data);
        var class = try ClassFile.parse(allocator, data);
        defer class.deinit();
        try visit(ctx, path, &class);
    }
}

fn extract(allocator: std.mem.Allocator, reader: *std.Io.File.Reader, entry: std.zip.Iterator.Entry) ![]u8 {
    const data = try allocator.alloc(u8, @intCast(entry.uncompressed_size));
    errdefer allocator.free(data);
    var writer = std.Io.Writer.fixed(data);
    try entry.extractTo(reader, &writer);
    if (std.hash.Crc32.hash(data) != entry.crc32) return error.InvalidChecksum;
    return data;
}

/// Read a single entry with CRC and size checks. The caller frees the returned bytes.
pub fn readEntry(allocator: std.mem.Allocator, reader: *std.Io.File.Reader, name: []const u8, limit: usize) ![]u8 {
    try reader.seekTo(0);
    var iter = try std.zip.Iterator.init(reader);
    var filename: [std.math.maxInt(u16)]u8 = undefined;
    while (try iter.next()) |entry| {
        if (std.mem.eql(u8, try entry.getFilename(reader, &filename, .{}), name)) {
            if (entry.uncompressed_size > limit) return error.EntryTooLarge;
            return extract(allocator, reader, entry);
        }
    }
    return error.EntryNotFound;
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

test "read one non-class entry repeatedly with an independent size bound" {
    const io = std.testing.io;
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    try tmp.dir.writeFile(io, .{ .sub_path = "test.jar", .data = fixture });
    const file = try tmp.dir.openFile(io, "test.jar", .{});
    defer file.close(io);
    var buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &buffer);
    const alloc = std.testing.allocator;
    try std.testing.expectError(error.EntryTooLarge, readEntry(alloc, &reader, "resources.arsc", 3));
    const bytes = try readEntry(alloc, &reader, "resources.arsc", 4);
    defer alloc.free(bytes);
    try std.testing.expectEqualStrings("skip", bytes);
    try std.testing.expectError(error.EntryNotFound, readEntry(alloc, &reader, "missing", 4));
}

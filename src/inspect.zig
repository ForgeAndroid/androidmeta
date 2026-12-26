const std = @import("std");
const meta = @import("root.zig");

const Counts = struct {
    classes: usize = 0,
    fields: usize = 0,
    methods: usize = 0,

    fn visit(self: *Counts, _: []const u8, class: *const meta.ClassFile) !void {
        self.classes += 1;
        self.fields += class.fields.len;
        self.methods += class.methods.len;
    }
};

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len != 2) return error.ExpectedInputPath;
    if (std.mem.endsWith(u8, args[1], ".xml")) {
        const bytes = try std.Io.Dir.cwd().readFileAlloc(init.io, args[1], init.gpa, .limited(64 * 1024 * 1024));
        defer init.gpa.free(bytes);
        var versions = try meta.ApiVersions.parse(init.gpa, bytes);
        defer versions.deinit();
        var methods: usize = 0;
        var fields: usize = 0;
        var classes = versions.classes.valueIterator();
        while (classes.next()) |class| {
            for (class.members) |m| switch (m.kind) {
                .method => methods += 1,
                .field => fields += 1,
                else => {},
            };
        }
        std.debug.print("XML: {d} classes, {d} fields, {d} methods, {d} extension SDKs\n", .{ versions.classes.count(), fields, methods, versions.sdks.len });
        return;
    }
    const file = try std.Io.Dir.cwd().openFile(init.io, args[1], .{});
    defer file.close(init.io);
    var buffer: [65536]u8 = undefined;
    var reader = file.reader(init.io, &buffer);
    var counts: Counts = .{};
    try meta.Jar.walk(init.gpa, &reader, .{}, &counts, Counts.visit);
    std.debug.print("{d} classes, {d} fields, {d} methods\n", .{ counts.classes, counts.fields, counts.methods });
}

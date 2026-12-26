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
    if (args.len != 2 and args.len != 3) return error.ExpectedInputPath;
    if (args.len == 2 and std.mem.endsWith(u8, args[1], ".xml")) {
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
    if (args.len == 3) {
        const xml = try std.Io.Dir.cwd().readFileAlloc(init.io, args[2], init.gpa, .limited(64 * 1024 * 1024));
        defer init.gpa.free(xml);
        var model = try meta.Model.load(init.gpa, &reader, xml);
        defer model.deinit();
        var missing: Counts = .{};
        var inherited: usize = 0;
        var names = std.enums.EnumArray(meta.Model.Qualification, usize).initFill(0);
        var unique: std.StringHashMapUnmanaged(void) = .empty;
        defer unique.deinit(init.gpa);
        for (model.classes) |c| {
            unique.clearRetainingCapacity();
            if (c.api == null) missing.classes += 1;
            counts.classes += 1;
            counts.methods += c.methods.len;
            counts.fields += c.fields.len;
            for (c.fields) |f| {
                if (f.api == null) missing.fields += 1;
            }
            for (c.methods) |m| {
                if ((try unique.getOrPut(init.gpa, m.binding_name)).found_existing) return error.DuplicateBinding;
                names.getPtr(m.qualification).* += 1;
                if (m.source) |owner| {
                    if (!std.mem.eql(u8, owner, c.name)) inherited += 1;
                } else missing.methods += 1;
            }
        }
        std.debug.print("Model: {d} classes, {d} fields, {d} methods\n", .{ counts.classes, counts.fields, counts.methods });
        std.debug.print("Method history: {d} direct, {d} inherited, {d} unknown\n", .{ counts.methods - inherited - missing.methods, inherited, missing.methods });
        std.debug.print("Other unknowns: {d} classes, {d} fields\n", .{ missing.classes, missing.fields });
        std.debug.print("Method names: {d} single, {d} short, {d} enclosing, {d} package, {d} descriptor\n", .{ names.get(.single), names.get(.short), names.get(.enclosing), names.get(.package), names.get(.descriptor) });
        return;
    }
    try meta.Jar.walk(init.gpa, &reader, .{}, &counts, Counts.visit);
    std.debug.print("{d} classes, {d} fields, {d} methods\n", .{ counts.classes, counts.fields, counts.methods });
}

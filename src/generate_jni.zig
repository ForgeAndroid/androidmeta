const std = @import("std");
const meta = @import("root.zig");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 3 or args.len > 4) {
        std.debug.print("usage: zig build jni -- android.jar api-versions.xml [output-dir]\n", .{});
        return error.InvalidArguments;
    }
    const dest = if (args.len >= 4) args[3] else "output/zig";
    const dir = std.Io.Dir.cwd();
    const file = try dir.openFile(init.io, args[1], .{});
    defer file.close(init.io);
    var input: [65536]u8 = undefined;
    var reader = file.reader(init.io, &input);
    const xml = try dir.readFileAlloc(init.io, args[2], init.gpa, .limited(64 * 1024 * 1024));
    defer init.gpa.free(xml);
    var model = try meta.Model.load(init.gpa, &reader, xml);
    defer model.deinit();
    var resources = if (model.find("android/R$attr") != null) try meta.Arsc.load(init.gpa, &reader, &model) else null;
    defer if (resources) |*table| table.deinit();
    const attrs = if (resources) |table| table.attributes else &.{};
    const out = try dir.createDirPathOpen(init.io, dest, .{});
    defer out.close(init.io);
    try meta.Zig.writeSdk(init.gpa, init.io, out, model.classes, attrs);
    std.debug.print("Wrote {s}/android.zig ({d} classes)\n", .{ dest, model.classes.len });
}

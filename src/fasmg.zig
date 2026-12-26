const std = @import("std");
const meta = @import("root.zig");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 3 or args.len > 5) {
        std.debug.print("usage: zig build fasmg -- android.jar api-versions.xml [android.inc [min-sdk]]\n", .{});
        return error.InvalidArguments;
    }
    const dest = if (args.len >= 4) args[3] else "output/fasmg/android.inc";
    if (!std.mem.endsWith(u8, dest, ".inc")) return error.ExpectedIncludePath;
    const min_sdk = if (args.len == 5) try std.fmt.parseInt(u32, args[4], 10) else null;
    const dir = std.Io.Dir.cwd();
    const file = try dir.openFile(init.io, args[1], .{});
    defer file.close(init.io);
    var input: [65536]u8 = undefined;
    var reader = file.reader(init.io, &input);
    const xml = try dir.readFileAlloc(init.io, args[2], init.gpa, .limited(64 * 1024 * 1024));
    defer init.gpa.free(xml);
    var model = try meta.Model.load(init.gpa, &reader, xml);
    defer model.deinit();
    var output = try dir.createFileAtomic(init.io, dest, .{ .make_path = true, .replace = true });
    defer output.deinit(init.io);
    var buffer: [65536]u8 = undefined;
    var writer = output.file.writer(init.io, &buffer);
    try meta.Fasmg.write(&writer.interface, model.classes, .{ .min_sdk = min_sdk });
    try writer.interface.flush();
    try output.replace(init.io);
    std.debug.print("Wrote {s} ({d} classes)\n", .{ dest, model.classes.len });
}

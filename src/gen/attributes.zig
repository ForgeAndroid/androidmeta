const std = @import("std");
const Attribute = @import("../android/arsc.zig").Attribute;
const Writer = std.Io.Writer;
const Bytes = []const u8;

const formats = .{
    .reference = 1,
    .string = 2,
    .integer = 4,
    .boolean = 8,
    .color = 16,
    .float = 32,
    .dimension = 64,
    .fraction = 128,
    .@"enum" = 0x10000,
    .flags = 0x20000,
    .any = 0xffff,
};

fn identifier(w: *Writer, name: Bytes) !void {
    if (name.len == 0 or std.ascii.isDigit(name[0])) return error.InvalidIdentifier;
    for (name) |ch| {
        if (!std.ascii.isAlphanumeric(ch) and ch != '_' and ch != '-') return error.InvalidIdentifier;
        try w.writeByte(if (ch == '-') '_' else ch);
    }
}

pub fn fasmg(w: *Writer, attrs: []const Attribute) !void {
    try w.writeAll("; Generated from resources.arsc by androidmeta.\nif ~ definite __androidmeta_attrs\n__androidmeta_attrs := 1\n");
    inline for (@typeInfo(@TypeOf(formats)).@"struct".field_names) |f| {
        try w.print("android.format.{s} := ${x:0>8}\n", .{ f, @field(formats, f) });
    }
    for (attrs) |a| {
        if (std.mem.findScalar(u8, a.name, '-') != null) return error.InvalidIdentifier;
        try w.writeAll("\nandroid.attr.");
        try identifier(w, a.name);
        try w.print(" := ${x:0>8}\n", .{a.id});
        try w.print("android.attr.{s}.name := \"{s}\"\nandroid.attr.{s}.format := ${x:0>8}\n", .{ a.name, a.name, a.name, a.format });
        if (a.min) |v| try w.print("android.attr.{s}.min := {d}\n", .{ a.name, v });
        if (a.max) |v| try w.print("android.attr.{s}.max := {d}\n", .{ a.name, v });
        if (a.localization) |v| try w.print("android.attr.{s}.localization := {d}\n", .{ a.name, v });
        for (a.symbols) |s| {
            try w.print("android.attr.{s}.", .{a.name});
            try identifier(w, s.name);
            try w.print(" := ${x:0>8}\n", .{s.value});
        }
    }
    try w.writeAll("end if\n");
}

pub fn axml(w: *Writer, attrs: []const Attribute) !void {
    try w.writeAll(@embedFile("axml.inc"));
    try w.writeByte('\n');
    for (attrs) |a| {
        try w.print("defattr android.attr.{s}.name, android.attr.{s}\n", .{ a.name, a.name });
    }
    try w.writeAll("end if\n");
}

pub fn zig(w: *Writer, attrs: []const Attribute) !void {
    try w.writeAll("// Generated from resources.arsc by androidmeta.\npub const Format = struct {\n");
    inline for (@typeInfo(@TypeOf(formats)).@"struct".field_names) |f| {
        try w.print("    pub const {f}: u32 = 0x{x:0>8};\n", .{ std.zig.fmtId(f), @field(formats, f) });
    }
    try w.writeAll("};\n");
    for (attrs) |a| {
        try w.print("\npub const {f} = struct {{\n    pub const id: u32 = 0x{x:0>8};\n    pub const format: u32 = 0x{x:0>8};\n", .{ std.zig.fmtId(a.name), a.id, a.format });
        if (a.min) |v| try w.print("    pub const min: i32 = {d};\n", .{v});
        if (a.max) |v| try w.print("    pub const max: i32 = {d};\n", .{v});
        if (a.localization) |v| try w.print("    pub const localization: u32 = {d};\n", .{v});
        for (a.symbols) |s| try w.print("    pub const {f}: u32 = 0x{x:0>8};\n", .{ std.zig.fmtId(s.name), s.value });
        try w.writeAll("};\n");
    }
}

test "generate matching enum names, format masks and framework registration" {
    const attrs = [_]Attribute{.{
        .name = "restrictionType",
        .id = 0x01010493,
        .format = 0x10000,
        .symbols = &.{.{ .name = "multi-select", .value = 4 }},
    }};
    var out: Writer.Allocating = .init(std.testing.allocator);
    defer out.deinit();
    try fasmg(&out.writer, &attrs);
    try std.testing.expect(std.mem.find(u8, out.written(), "android.attr.restrictionType.multi_select := $00000004") != null);
    out.clearRetainingCapacity();
    try axml(&out.writer, &attrs);
    try std.testing.expect(std.mem.find(u8, out.written(), "defattr android.attr.restrictionType.name, android.attr.restrictionType") != null);
    out.clearRetainingCapacity();
    try zig(&out.writer, &attrs);
    try std.testing.expect(std.mem.find(u8, out.written(), "pub const @\"multi-select\": u32 = 0x00000004;") != null);
}

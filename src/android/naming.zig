//! Shared, case-sensitive method paths. The model arena owns generated names.
const std = @import("std");
const Model = @import("model.zig");
const Method = Model.Method;
const Bytes = []const u8;
const Allocator = std.mem.Allocator;

pub const Qualification = enum { single, short, enclosing, package, descriptor };

fn eq(a: Bytes, b: Bytes) bool {
    return std.mem.eql(u8, a, b);
}

fn safe(s: Bytes) bool {
    if (s.len == 0 or std.ascii.isDigit(s[0]) or std.mem.startsWith(u8, s, "jvm_")) return false;
    for (s) |ch| if (!std.ascii.isAlphanumeric(ch) and ch != '_') return false;
    return true;
}

fn hasField(fields: []const Model.Field, name: Bytes) bool {
    for (fields) |field| if (eq(field.name, name)) return true;
    return false;
}

fn baseName(alloc: Allocator, name: Bytes, fields: []const Model.Field, methods: []const Method) !Bytes {
    const ctor = eq(name, "<init>");
    const base = if (ctor) "new" else name;
    if ((ctor or !eq(name, "new")) and safe(base) and !hasField(fields, base)) return base;
    const suffixed = try std.mem.concat(alloc, u8, &.{ base, "_" });
    if ((ctor or !eq(name, "new")) and safe(suffixed) and !hasField(fields, suffixed)) {
        for (methods) |m| {
            if (eq(m.name, suffixed)) break;
        } else return suffixed;
    }
    // Reserve this prefix even on valid Java identifiers to keep escaping injective.
    var escaped: Bytes = try std.fmt.allocPrint(alloc, "jvm_{x}", .{name});
    while (hasField(fields, escaped)) escaped = try std.mem.concat(alloc, u8, &.{ escaped, "_" });
    return escaped;
}

fn leaf(name: Bytes, separator: u8) Bytes {
    return if (std.mem.findScalarLast(u8, name, separator)) |i| name[i + 1 ..] else name;
}

fn simple(name: Bytes) Bytes {
    return leaf(leaf(name, '/'), '$');
}

// Keep unrelated arguments short even when another argument needs a package.
fn ambiguous(group: []const Method, index: usize, name: Bytes) bool {
    for (group) |m| {
        if (index >= m.signature.parameters.len) continue;
        const other = m.signature.parameters[index].class orelse continue;
        if (!eq(name, other) and eq(simple(name), simple(other))) return true;
    }
    return false;
}

fn path(alloc: Allocator, base: Bytes, group: []const Method, m: Method) !Bytes {
    if (m.qualification == .descriptor)
        return std.fmt.allocPrint(alloc, "{s}.jvm_{x}", .{ base, m.descriptor });
    var buf: std.ArrayList(u8) = .empty;
    try buf.appendSlice(alloc, base);
    try buf.append(alloc, '.');
    if (m.signature.parameters.len == 0) try buf.appendSlice(alloc, "none");
    for (m.signature.parameters, 0..) |param, i| {
        if (i != 0) try buf.append(alloc, '_');
        if (param.class) |name| {
            const part = if (m.qualification == .short or !ambiguous(group, i, name))
                simple(name)
            else if (m.qualification == .enclosing)
                leaf(name, '/')
            else
                name;
            for (part) |ch| try buf.append(alloc, if (ch == '/' or ch == '$') '_' else ch);
        } else try buf.appendSlice(alloc, @tagName(param.kind));
        for (0..param.dimensions) |_| try buf.appendSlice(alloc, "Array");
    }
    const suffix = buf.items[base.len + 1 ..];
    if (!safe(suffix)) return std.fmt.allocPrint(alloc, "{s}.jvm_type_{x}", .{ base, suffix });
    return buf.items;
}

// Methods are sorted by original name and descriptor. Promote every participant
// in a collision together, then recheck against the entire overload set.
pub fn assign(alloc: Allocator, fields: []const Model.Field, methods: []Method) !void {
    var start: usize = 0;
    while (start < methods.len) {
        var end = start + 1;
        while (end < methods.len and eq(methods[start].name, methods[end].name)) : (end += 1) {
            if (eq(methods[end - 1].descriptor, methods[end].descriptor)) return error.DuplicateMethod;
        }
        const group = methods[start..end];
        start = end;
        const base = try baseName(alloc, group[0].name, fields, methods);
        if (group.len == 1) {
            group[0].binding_name = base;
            continue;
        }
        for (group) |*m| {
            m.qualification = .short;
            m.binding_name = try path(alloc, base, group, m.*);
        }
        const retry = try alloc.alloc(bool, group.len);
        while (true) {
            @memset(retry, false);
            for (group, 0..) |m, i| {
                for (group[0..i], 0..) |prev, j| {
                    if (eq(prev.binding_name, m.binding_name)) {
                        retry[i] = true;
                        retry[j] = true;
                    }
                }
            }
            if (std.mem.findScalar(bool, retry, true) == null) break;
            for (group, retry) |*m, collision| {
                if (!collision) continue;
                m.qualification = switch (m.qualification) {
                    .short => .enclosing,
                    .enclosing => .package,
                    .package => .descriptor,
                    else => return error.DuplicateBinding,
                };
                m.binding_name = try path(alloc, base, group, m.*);
            }
        }
    }
}

const testing = std.testing;

fn example(alloc: Allocator, name: Bytes, desc: Bytes) !Method {
    return .{ .name = name, .descriptor = desc, .flags = 1, .api = null, .source = null, .signature = try Model.Signature.parse(alloc, desc) };
}

test "namespace only overloaded calls, including constructors and arrays" {
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var methods = [_]Method{
        try example(a, "<init>", "()V"),
        try example(a, "<init>", "([[I)V"),
        try example(a, "drawText", "(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V"),
        try example(a, "drawText", "([CIIFFLandroid/graphics/Paint;)V"),
        try example(a, "getColor", "()I"),
        try example(a, "resume", "()V"),
    };
    try assign(a, &.{}, &methods);
    const expected = [_]Bytes{ "new.none", "new.intArrayArray", "drawText.String_int_int_float_float_Paint", "drawText.charArray_int_int_float_float_Paint", "getColor", "resume" };
    for (methods, expected) |m, path_name| try testing.expectEqualStrings(path_name, m.binding_name);
    try testing.expectEqualStrings("<init>", methods[0].name);
}

test "only conflicting types expand and promoted names are rechecked" {
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var methods = [_]Method{
        try example(a, "f", "(La/A$X;)V"),
        try example(a, "f", "(La/B$X;)V"),
        try example(a, "f", "(La/B_X;)V"),
        try example(a, "f", "(La/Y;)V"),
        try example(a, "format", "(La/BigDecimal;Ljava/lang/String;)V"),
        try example(a, "format", "(Lb/BigDecimal;Ljava/lang/String;)V"),
    };
    try assign(a, &.{}, &methods);
    try testing.expectEqualStrings("f.A_X", methods[0].binding_name);
    try testing.expect(!eq(methods[1].binding_name, methods[2].binding_name));
    try testing.expectEqualStrings("f.Y", methods[3].binding_name);
    try testing.expectEqualStrings("format.a_BigDecimal_String", methods[4].binding_name);
    try testing.expectEqualStrings("format.b_BigDecimal_String", methods[5].binding_name);
}

test "descriptor fallback covers return-only overloads and duplicate declarations fail" {
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var methods = [_]Method{ try example(a, "f", "()I"), try example(a, "f", "()J") };
    try assign(a, &.{}, &methods);
    try testing.expectEqual(.descriptor, methods[0].qualification);
    try testing.expect(!eq(methods[0].binding_name, methods[1].binding_name));
    methods[1] = methods[0];
    try testing.expectError(error.DuplicateMethod, assign(a, &.{}, &methods));
}

test "reserved words, existing suffixes, constructor aliases and fields stay distinct" {
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const fields = [_]Model.Field{.{ .name = "mark", .descriptor = "I", .flags = 1, .api = null, .constant = null, .type = .{ .kind = .int } }};
    var methods = [_]Method{
        try example(a, "<init>", "()V"),
        try example(a, "mark", "()V"),
        try example(a, "new", "()V"),
        try example(a, "test", "()V"),
        try example(a, "test_", "()V"),
    };
    try assign(a, &fields, &methods);
    try testing.expectEqualStrings("mark_", methods[1].binding_name);
    for (methods, 0..) |m, i| {
        try testing.expect(safe(m.binding_name) or std.mem.startsWith(u8, m.binding_name, "jvm_"));
        for (methods[0..i]) |other| try testing.expect(!eq(m.binding_name, other.binding_name));
    }
}

pub const ZigPath = struct {
    path: Bytes,

    pub fn format(self: ZigPath, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        var parts = std.mem.splitScalar(u8, self.path, '.');
        try std.zig.fmtId(parts.first()).format(writer);
        while (parts.next()) |part| {
            try writer.writeByte('.');
            try std.zig.fmtId(part).format(writer);
        }
    }
};

test "quote Zig identifiers per segment without changing fasmg names" {
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var methods = [_]Method{
        try example(a, "resume", "()V"),
        try example(a, "union", "(I)V"),
        try example(a, "union", "(Lpkg/type;)V"),
    };
    try assign(a, &.{}, &methods);
    try testing.expectEqualStrings("resume", methods[0].binding_name);
    try testing.expectEqualStrings("union.type", methods[2].binding_name);
    try testing.expectFmt("@\"resume\"", "{f}", .{methods[0].fmtZigName()});
    try testing.expectFmt("@\"union\".int", "{f}", .{methods[1].fmtZigName()});
    try testing.expectFmt("@\"union\".@\"type\"", "{f}", .{methods[2].fmtZigName()});
}

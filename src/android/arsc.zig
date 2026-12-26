//! Android framework attribute bags from the compiled resource table.
const std = @import("std");
const Jar = @import("../jvm/jar.zig");
const Model = @import("model.zig");
const Arsc = @This();
const Allocator = std.mem.Allocator;
const Bytes = []const u8;

arena: std.heap.ArenaAllocator,
attributes: []const Attribute,

pub const Symbol = struct { name: Bytes, value: u32 };
pub const Attribute = struct {
    name: Bytes,
    id: u32,
    format: u32,
    min: ?i32 = null,
    max: ?i32 = null,
    localization: ?u32 = null,
    symbols: []const Symbol,
};

fn span(bytes: Bytes, off: usize, len: usize) !Bytes {
    if (off > bytes.len or len > bytes.len - off) return error.InvalidTable;
    return bytes[off..][0..len];
}
fn half(bytes: Bytes, off: usize) !u16 {
    return std.mem.readInt(u16, (try span(bytes, off, 2))[0..2], .little);
}
fn word(bytes: Bytes, off: usize) !u32 {
    return std.mem.readInt(u32, (try span(bytes, off, 4))[0..4], .little);
}

const Chunk = struct {
    kind: u16,
    header: usize,
    data: Bytes,

    fn read(bytes: Bytes) !Chunk {
        const header = try half(bytes, 2);
        const size = try word(bytes, 4);
        if (header < 8 or size < header) return error.InvalidTable;
        return .{ .kind = try half(bytes, 0), .header = header, .data = try span(bytes, 0, size) };
    }

    fn next(rest: *Bytes) !?Chunk {
        if (rest.len == 0) return null;
        const chunk = try read(rest.*);
        rest.* = rest.*[chunk.data.len..];
        return chunk;
    }
};

const Pool = struct {
    offsets: Bytes,
    data: Bytes,
    utf8: bool,

    fn init(pkg: Bytes, off: usize) !Pool {
        if (off >= pkg.len) return error.InvalidTable;
        const c = try Chunk.read(pkg[off..]);
        if (c.kind != 1 or c.header < 28) return error.InvalidPool;
        const count: usize = try word(c.data, 8);
        const start = try word(c.data, 20);
        const offsets = try span(c.data, c.header, try std.math.mul(usize, count, 4));
        if (start < c.header + offsets.len or start > c.data.len) return error.InvalidPool;
        return .{ .offsets = offsets, .data = c.data[start..], .utf8 = try word(c.data, 16) & 256 != 0 };
    }

    fn length8(bytes: Bytes, pos: *usize) !usize {
        const n = (try span(bytes, pos.*, 1))[0];
        pos.* += 1;
        if (n < 128) return n;
        const lo = (try span(bytes, pos.*, 1))[0];
        pos.* += 1;
        return @as(usize, n & 127) * 256 + lo;
    }

    fn get(pool: Pool, alloc: Allocator, index: usize) !Bytes {
        if (index >= pool.offsets.len / 4) return error.InvalidPoolIndex;
        const off = try word(pool.offsets, index * 4);
        if (off >= pool.data.len) return error.InvalidPool;
        const s = pool.data[off..];
        if (pool.utf8) {
            var pos: usize = 0;
            _ = try length8(s, &pos);
            const n = try length8(s, &pos);
            if ((try span(s, pos + n, 1))[0] != 0) return error.InvalidPool;
            return s[pos..][0..n];
        }
        var n: usize = try half(s, 0);
        var pos: usize = 2;
        if (n & 0x8000 != 0) {
            n = (n & 0x7fff) * 65536 + try half(s, 2);
            pos = 4;
        }
        if (n > (s.len - pos) / 2 or try half(s, pos + n * 2) != 0) return error.InvalidPool;
        const units = try alloc.alloc(u16, n);
        @memcpy(std.mem.sliceAsBytes(units), s[pos..][0 .. n * 2]);
        return std.unicode.utf16LeToUtf8Alloc(alloc, units);
    }
};

const Entry = struct { name: Bytes, bag: ?Bytes };
const Table = struct {
    alloc: Allocator,
    entries: std.AutoHashMapUnmanaged(u32, Entry) = .empty,
    aliases: std.AutoHashMapUnmanaged(u32, u32) = .empty,

    fn package(t: *Table, c: Chunk) !void {
        if (c.header < 284) return error.InvalidPackage;
        if (try word(c.data, 8) != 1) return;
        const types = try Pool.init(c.data, try word(c.data, 268));
        const keys = try Pool.init(c.data, try word(c.data, 276));
        const offset = if (c.header >= 288) try word(c.data, 284) else 0;
        var rest = c.data[c.header..];
        while (try Chunk.next(&rest)) |child| switch (child.kind) {
            0x0201 => {
                if (child.header < 20 or child.data[8] == 0) return error.InvalidType;
                const kind = try types.get(t.alloc, child.data[8] - 1);
                const attr = std.mem.eql(u8, kind, "attr");
                if (!attr and !std.mem.eql(u8, kind, "id")) continue;
                if (offset > 255 - child.data[8]) return error.InvalidType;
                const base = 0x01000000 | ((offset + child.data[8]) << 16);
                try t.readType(child, keys, base, attr);
            },
            0x0206 => {
                if (child.header < 12) return error.InvalidAlias;
                const n: usize = try word(child.data, 8);
                if (n > (child.data.len - child.header) / 8) return error.InvalidAlias;
                for (0..n) |i| {
                    const at = child.header + i * 8;
                    try t.aliases.put(t.alloc, try word(child.data, at), try word(child.data, at + 4));
                }
            },
            else => {},
        };
    }

    fn readType(t: *Table, c: Chunk, keys: Pool, base: u32, attr: bool) !void {
        const flags = c.data[9];
        const count: usize = try word(c.data, 12);
        const start: usize = try word(c.data, 16);
        if (count > 65536 or start < c.header or start > c.data.len) return error.InvalidType;
        const offsets = c.data[c.header..start];
        for (0..count) |i| {
            const loc = try location(offsets, flags, i) orelse continue;
            if (loc.off > c.data.len - start) return error.InvalidEntry;
            const e = c.data[start + loc.off ..];
            if (e.len < 8) return error.InvalidEntry;
            const bits = try half(e, 2);
            const key = if (bits & 8 != 0) try half(e, 0) else try word(e, 4);
            const name = try keys.get(t.alloc, key);
            var bag: ?Bytes = null;
            if (attr) {
                const header = try half(e, 0);
                if (bits & 1 == 0 or bits & 8 != 0 or header < 16) return error.InvalidBag;
                const n: usize = try word(e, 12);
                bag = try span(e, header, try std.math.mul(usize, n, 12));
            }
            try t.entries.put(t.alloc, base | loc.index, .{ .name = name, .bag = bag });
        }
    }

    fn resolve(t: Table, id: u32) !u32 {
        var result = id;
        var remaining = t.aliases.count();
        while (t.aliases.get(result)) |next| {
            if (remaining == 0) return error.AliasCycle;
            remaining -= 1;
            result = next;
        }
        return result;
    }

    fn attribute(t: Table, alloc: Allocator, id: u32, name: Bytes) !Attribute {
        const final = try t.resolve(id);
        const entry = t.entries.get(final) orelse return error.MissingAttribute;
        if (!std.mem.eql(u8, name, entry.name)) return error.AttributeMismatch;
        const bag = entry.bag orelse return error.InvalidBag;
        var a: Attribute = .{ .name = try alloc.dupe(u8, name), .id = final, .format = 0, .symbols = &.{} };
        var symbols: std.ArrayList(Symbol) = .empty;
        for (0..bag.len / 12) |i| {
            if (try half(bag, i * 12 + 4) != 8) return error.InvalidBag;
            const key = try word(bag, i * 12);
            const value = try word(bag, i * 12 + 8);
            switch (key) {
                0x01000000 => a.format = value,
                0x01000001 => a.min = @bitCast(value),
                0x01000002 => a.max = @bitCast(value),
                0x01000003 => a.localization = value,
                else => {
                    const symbol = t.entries.get(try t.resolve(key)) orelse return error.MissingSymbol;
                    try symbols.append(alloc, .{ .name = try alloc.dupe(u8, symbol.name), .value = value });
                },
            }
        }
        if (a.format == 0) return error.MissingFormat;
        a.symbols = symbols.items;
        return a;
    }
};

const Location = struct { index: u32, off: usize };
fn location(offsets: Bytes, flags: u8, i: usize) !?Location {
    if (flags & 1 != 0) return .{ .index = try half(offsets, i * 4), .off = @as(usize, try half(offsets, i * 4 + 2)) * 4 };
    if (flags & 2 != 0) {
        const off = try half(offsets, i * 2);
        if (off == 0xffff) return null;
        return .{ .index = @intCast(i), .off = @as(usize, off) * 4 };
    }
    const off = try word(offsets, i * 4);
    if (off == 0xffffffff) return null;
    return .{ .index = @intCast(i), .off = off };
}

/// Select the public framework attributes using the fields of android/R$attr.
/// The result owns all returned names and symbols. Release with deinit.
pub fn parse(allocator: Allocator, bytes: Bytes, fields: []const Model.Field) !Arsc {
    var scratch = std.heap.ArenaAllocator.init(allocator);
    defer scratch.deinit();
    const root = try Chunk.read(bytes);
    if (root.kind != 2 or root.header < 12 or root.data.len != bytes.len) return error.InvalidTable;
    var t: Table = .{ .alloc = scratch.allocator() };
    var rest = root.data[root.header..];
    var packages: usize = 0;
    while (try Chunk.next(&rest)) |c| {
        if (c.kind != 0x200) continue;
        try t.package(c);
        packages += 1;
    }
    if (packages != try word(bytes, 8)) return error.InvalidTable;
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    const attrs = try alloc.alloc(Attribute, fields.len);
    for (fields, attrs) |f, *a| {
        const v = f.constant orelse return error.InvalidAttribute;
        if (v != .int) return error.InvalidAttribute;
        a.* = try t.attribute(alloc, @bitCast(v.int), f.name);
    }
    return .{ .arena = arena, .attributes = attrs };
}

/// Read the framework table from the same JAR used by model.
pub fn load(allocator: Allocator, reader: *std.Io.File.Reader, model: *const Model) !Arsc {
    const c = model.find("android/R$attr") orelse return error.MissingAttributeClass;
    const bytes = try Jar.readEntry(allocator, reader, "resources.arsc", 128 * 1024 * 1024);
    defer allocator.free(bytes);
    return parse(allocator, bytes, c.fields);
}

pub fn deinit(self: *Arsc) void {
    self.arena.deinit();
    self.* = undefined;
}

const testing = std.testing;

// One attr bag, one compact id entry, a staged id and a mix of UTF-16
// type names and UTF-8 keys. All offsets are relative to their own chunks.
const types_fixture =
    "\x01\x00\x1c\x00\x38\x00\x00\x00" ++
    "\x02\x00\x00\x00" ++ @as([8]u8, @splat(0)) ++ "\x24\x00\x00\x00" ++ @as([8]u8, @splat(0)) ++
    "\x0c\x00\x00\x00" ++ "\x04\x00a\x00t\x00t\x00r\x00\x00\x00\x02\x00i\x00d\x00\x00\x00";
const keys_fixture =
    "\x01\x00\x1c\x00\x34\x00\x00\x00" ++
    "\x02\x00\x00\x00" ++ @as([4]u8, @splat(0)) ++ "\x00\x01\x00\x00\x24\x00\x00\x00" ++ @as([8]u8, @splat(0)) ++
    "\x07\x00\x00\x00\x04\x04mode\x00\x04\x04auto\x00\x00\x00";
const attr_fixture =
    "\x01\x02\x18\x00\x44\x00\x00\x00\x01\x02\x00\x00" ++
    "\x01\x00\x00\x00\x1c\x00\x00\x00\x04\x00\x00\x00\x00\x00\xff\xff" ++
    "\x10\x00\x01\x00" ++ @as([8]u8, @splat(0)) ++ "\x02\x00\x00\x00" ++
    "\x00\x00\x00\x01\x08\x00\x00\x10\x00\x00\x01\x00" ++
    "\x07\x00\x03\x01\x08\x00\x00\x10\xff\xff\xff\xff";
const id_fixture =
    "\x01\x02\x18\x00\x24\x00\x00\x00\x02\x01\x00\x00" ++
    "\x01\x00\x00\x00\x1c\x00\x00\x00\x04\x00\x00\x00\x03\x00\x00\x00" ++
    "\x01\x00\x08\x10\x00\x00\x00\x00";
const aliases_fixture =
    "\x06\x02\x0c\x00\x14\x00\x00\x00\x01\x00\x00\x00\x07\x00\x03\x01\x03\x00\x02\x01";
const fixture =
    "\x02\x00\x0c\x00\x14\x02\x00\x00\x01\x00\x00\x00" ++
    "\x00\x02\x20\x01\x08\x02\x00\x00\x01\x00\x00\x00" ++
    @as([256]u8, @splat(0)) ++ "\x20\x01\x00\x00\x00\x00\x00\x00\x58\x01\x00\x00" ++ @as([8]u8, @splat(0)) ++
    types_fixture ++ keys_fixture ++ attr_fixture ++ id_fixture ++ aliases_fixture;

const field_fixture = Model.Field{ .name = "mode", .flags = 0x19, .descriptor = "I", .type = .{ .kind = .int }, .constant = .{ .int = 0x01010000 }, .api = null };

test "framework bag resolves sparse compact enum names through staged aliases" {
    var bytes = fixture.*;
    var table = try parse(testing.allocator, &bytes, &.{field_fixture});
    defer table.deinit();
    @memset(&bytes, 0);
    const a = table.attributes[0];
    try testing.expectEqualStrings("mode", a.name);
    try testing.expectEqual(0x10000, a.format);
    try testing.expectEqualStrings("auto", a.symbols[0].name);
    try testing.expectEqual(0xffffffff, a.symbols[0].value);
}

test "bad chunks, alias cycles, invalid entry offsets and R mismatches fail cleanly" {
    var wrong = field_fixture;
    wrong.name = "different";
    try testing.expectError(error.AttributeMismatch, parse(testing.allocator, fixture, &.{wrong}));
    var bytes = fixture.*;
    @memcpy(bytes[bytes.len - 4 ..], fixture[fixture.len - 8 .. fixture.len - 4]);
    try testing.expectError(error.AliasCycle, parse(testing.allocator, &bytes, &.{field_fixture}));
    bytes = fixture.*;
    bytes[12 + 288 + types_fixture.len + keys_fixture.len + 24] = 0xfe;
    try testing.expectError(error.InvalidEntry, parse(testing.allocator, &bytes, &.{field_fixture}));
    for (0..fixture.len) |len| try testing.expectError(error.InvalidTable, parse(testing.allocator, fixture[0..len], &.{field_fixture}));
    try testing.expectEqual(16, (try location("\x10\x00\x00\x00", 0, 0)).?.off);
    try testing.expect(try location("\xff\xff\xff\xff", 0, 0) == null);
}

const std = @import("std");
const ClassFile = @This();
const Reader = std.Io.Reader;
const Allocator = std.mem.Allocator;
const Bytes = []const u8;

arena: std.heap.ArenaAllocator,
minor: u16,
major: u16,
flags: u16,
name: Bytes,
super: ?Bytes,
interfaces: []const Bytes,
fields: []const Member,
methods: []const Member,
attributes: []const Attribute,

pub const Member = struct {
    flags: u16,
    name: Bytes,
    descriptor: Bytes,
    attributes: []const Attribute,
    constant: ?Constant,
};

pub const Attribute = struct { name: Bytes, data: Bytes };
pub const Constant = union(enum) {
    int: i32,
    long: i64,
    float: f32,
    double: f64,
    string: Bytes,
};

const Entry = union(enum) {
    unused,
    utf8: Bytes,
    class: u16,
    string: u16,
    number: Constant,
};

fn index(r: *Reader) !u16 {
    return r.takeInt(u16, .big);
}

const Parser = struct {
    r: *Reader,
    pool: []const Entry,
    alloc: Allocator,

    fn entry(p: Parser, i: u16) !Entry {
        if (i == 0 or i >= p.pool.len) return error.InvalidReference;
        return p.pool[i];
    }

    fn utf8(p: Parser, i: u16) !Bytes {
        return switch (try p.entry(i)) {
            .utf8 => |s| s,
            else => error.InvalidReference,
        };
    }

    fn className(p: Parser, i: u16) !Bytes {
        return switch (try p.entry(i)) {
            .class => |n| p.utf8(n),
            else => error.InvalidReference,
        };
    }

    fn attributes(p: Parser) ![]const Attribute {
        const list = try p.alloc.alloc(Attribute, try index(p.r));
        for (list) |*attr| {
            attr.name = try p.utf8(try index(p.r));
            attr.data = try p.r.take(try p.r.takeInt(u32, .big));
        }
        return list;
    }

    fn members(p: Parser, kind: enum { field, method }) ![]const Member {
        const list = try p.alloc.alloc(Member, try index(p.r));
        for (list) |*m| {
            m.flags = try index(p.r);
            m.name = try p.utf8(try index(p.r));
            m.descriptor = try p.utf8(try index(p.r));
            m.attributes = try p.attributes();
            m.constant = null;
            if (kind == .field) for (m.attributes) |attr| {
                if (!std.mem.eql(u8, attr.name, "ConstantValue")) continue;
                if (m.constant != null or attr.data.len != 2) return error.InvalidConstant;
                m.constant = switch (try p.entry(std.mem.readInt(u16, attr.data[0..2], .big))) {
                    .number => |v| v,
                    .string => |n| .{ .string = try p.utf8(n) },
                    else => return error.InvalidConstant,
                };
            };
        }
        return list;
    }
};

fn readPool(r: *Reader, alloc: Allocator) ![]const Entry {
    const pool = try alloc.alloc(Entry, try index(r));
    if (pool.len == 0) return error.InvalidPool;
    @memset(pool, .unused);
    var i: usize = 1;
    while (i < pool.len) : (i += 1) {
        const tag = try r.takeByte();
        pool[i] = switch (tag) {
            1 => .{ .utf8 = try r.take(try index(r)) },
            3 => .{ .number = .{ .int = try r.takeInt(i32, .big) } },
            4 => .{ .number = .{ .float = @bitCast(try r.takeInt(u32, .big)) } },
            5 => .{ .number = .{ .long = try r.takeInt(i64, .big) } },
            6 => .{ .number = .{ .double = @bitCast(try r.takeInt(u64, .big)) } },
            7 => .{ .class = try index(r) },
            8 => .{ .string = try index(r) },
            // References used only by code or opaque attributes.
            9, 10, 11, 12, 17, 18 => {
                _ = try r.take(4);
                continue;
            },
            15 => {
                _ = try r.take(3);
                continue;
            },
            16, 19, 20 => {
                _ = try r.take(2);
                continue;
            },
            else => return error.InvalidTag,
        };
        // JVM long and double constants reserve a second slot.
        if (tag == 5 or tag == 6) {
            i += 1;
            if (i == pool.len) return error.InvalidPool;
        }
    }
    return pool;
}

/// Parses metadata, borrowing modified UTF-8 strings and attribute data
/// from bytes. Keep bytes alive until deinit releases the owned tables.
pub fn parse(allocator: Allocator, bytes: Bytes) !ClassFile {
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    var r = Reader.fixed(bytes);
    if (try r.takeInt(u32, .big) != 0xcafebabe) return error.InvalidMagic;
    const minor = try index(&r);
    const major = try index(&r);
    const p: Parser = .{ .r = &r, .alloc = alloc, .pool = try readPool(&r, alloc) };
    const flags = try index(&r);
    const name = try p.className(try index(&r));
    const parent = try index(&r);
    const super = if (parent == 0) null else try p.className(parent);
    const interfaces = try alloc.alloc(Bytes, try index(&r));
    for (interfaces) |*iface| iface.* = try p.className(try index(&r));
    const fields = try p.members(.field);
    const methods = try p.members(.method);
    const attrs = try p.attributes();
    if (r.bufferedLen() != 0) return error.TrailingData;
    return .{ .arena = arena, .minor = minor, .major = major, .flags = flags, .name = name, .super = super, .interfaces = interfaces, .fields = fields, .methods = methods, .attributes = attrs };
}

pub fn deinit(self: *ClassFile) void {
    self.arena.deinit();
    self.* = undefined;
}

const sample = "\xca\xfe\xba\xbe\x00\x00\x00\x34\x00\x0c" ++
    "\x01\x00\x01C\x07\x00\x01" ++
    "\x01\x00\x10java/lang/Object\x07\x00\x03" ++
    "\x01\x00\x01X\x01\x00\x01J\x01\x00\x0dConstantValue" ++
    "\x05\xff\xff\xff\xff\xff\xff\xff\xfe" ++
    "\x01\x00\x01f\x01\x00\x04(I)V" ++
    "\x04\x21\x00\x02\x00\x04\x00\x00" ++
    "\x00\x01\x00\x19\x00\x05\x00\x06\x00\x01\x00\x07\x00\x00\x00\x02\x00\x08" ++
    "\x00\x01\x04\x01\x00\x0a\x00\x0b\x00\x00\x00\x00";

test "read class, wide constant and abstract method" {
    var c = try parse(std.testing.allocator, sample);
    defer c.deinit();
    try std.testing.expectEqualStrings("C", c.name);
    try std.testing.expectEqualStrings("java/lang/Object", c.super.?);
    try std.testing.expectEqual(-2, c.fields[0].constant.?.long);
    try std.testing.expectEqualStrings("(I)V", c.methods[0].descriptor);
}

test "reject truncation, invalid references and trailing data" {
    for (0..sample.len) |len| try std.testing.expectError(error.EndOfStream, parse(std.testing.allocator, sample[0..len]));
    var bad = sample.*;
    bad[16] = 2;
    try std.testing.expectError(error.InvalidReference, parse(std.testing.allocator, &bad));
    try std.testing.expectError(error.TrailingData, parse(std.testing.allocator, sample ++ "x"));
}

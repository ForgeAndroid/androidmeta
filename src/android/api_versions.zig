const std = @import("std");
const Xml = @import("xml.zig");
const ApiVersions = @This();
const Bytes = []const u8;
const Allocator = std.mem.Allocator;

arena: std.heap.ArenaAllocator,
classes: std.StringHashMapUnmanaged(Class),
sdks: []const Sdk,

pub const Sdk = struct { id: u32, name: Bytes, shortname: Bytes, reference: Bytes };
pub const Requirement = struct { id: u32, version: u32 };
pub const Availability = struct {
    since: u32,
    deprecated: ?u32 = null,
    removed: ?u32 = null,
    /// Alternative SDK requirements. ID zero denotes the Android platform.
    sdks: []const Requirement = &.{},
};

pub const Member = struct {
    pub const Kind = enum { field, method, extends, implements };

    kind: Kind,
    name: Bytes,
    descriptor: ?Bytes = null,
    api: Availability,
};

pub const Class = struct {
    module: ?Bytes,
    api: Availability,
    members: []const Member,

    /// Exact declaration lookup. Returned slices borrow the index and XML input.
    pub fn method(c: Class, name: Bytes, descriptor: Bytes) ?Availability {
        for (c.members) |m| {
            if (m.kind == .method and eq(m.name, name) and eq(m.descriptor.?, descriptor)) return m.api;
        }
        return null;
    }

    pub fn field(c: Class, name: Bytes) ?Availability {
        for (c.members) |m| {
            if (m.kind == .field and eq(m.name, name)) return m.api;
        }
        return null;
    }
};

fn eq(a: Bytes, b: Bytes) bool {
    return std.mem.eql(u8, a, b);
}

fn number(s: Bytes) !u32 {
    for (s) |ch| if (!std.ascii.isDigit(ch)) return error.InvalidNumber;
    return std.fmt.parseInt(u32, s, 10) catch return error.InvalidNumber;
}

fn requirements(alloc: Allocator, s: Bytes) ![]const Requirement {
    if (s.len == 0) return &.{};
    const list = try alloc.alloc(Requirement, 1 + std.mem.count(u8, s, ","));
    var parts = std.mem.splitScalar(u8, s, ',');
    for (list) |*item| {
        const pair = parts.next().?;
        const sep = std.mem.findScalar(u8, pair, ':') orelse return error.InvalidSdk;
        item.* = .{ .id = try number(pair[0..sep]), .version = try number(pair[sep + 1 ..]) };
    }
    return list;
}

fn earliest(value: ?Bytes, inherited: ?u32) !?u32 {
    const level = try number(value orelse return inherited);
    return @min(level, inherited orelse level);
}

fn availability(alloc: Allocator, t: *const Xml.Tag, parent: Availability) !Availability {
    const since = t.get("since");
    return .{
        .since = if (since) |s| try number(s) else parent.since,
        .deprecated = try earliest(t.get("deprecated"), parent.deprecated),
        .removed = try earliest(t.get("removed"), parent.removed),
        // A later platform-only declaration need not exist in the class's extension.
        .sdks = if (t.get("sdks")) |s| try requirements(alloc, s) else if (since == null) parent.sdks else &.{},
    };
}

fn readMember(alloc: Allocator, t: *const Xml.Tag, parent: Availability) !Member {
    if (t.kind != .empty) return error.InvalidStructure;
    const name = try t.require("name");
    var member: Member = .{
        .kind = std.meta.stringToEnum(Member.Kind, t.name) orelse return error.InvalidStructure,
        .name = name,
        .api = try availability(alloc, t, parent),
    };
    if (member.kind == .method) {
        const start = std.mem.findScalar(u8, name, '(') orelse return error.InvalidMethod;
        const end = std.mem.findScalar(u8, name, ')') orelse return error.InvalidMethod;
        if (start == 0 or end <= start or end + 1 == name.len) return error.InvalidMethod;
        member.name = name[0..start];
        member.descriptor = name[start..];
    }
    return member;
}

/// Parse Metalava schema 3. Keep bytes alive until deinit, which releases
/// all tables and decoded strings. Lookups use slash-separated JVM names.
pub fn parse(allocator: Allocator, bytes: Bytes) !ApiVersions {
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    var xml: Xml = .{ .rest = bytes, .alloc = alloc };
    const root = try xml.next() orelse return error.InvalidStructure;
    if (root.kind != .open or !eq(root.name, "api")) return error.InvalidStructure;
    if (!eq(try root.require("version"), "3")) return error.UnsupportedSchema;
    var classes: std.StringHashMapUnmanaged(Class) = .empty;
    var sdks: std.ArrayList(Sdk) = .empty;
    var members: std.ArrayList(Member) = .empty;
    defer members.deinit(allocator);
    while (true) {
        const t = try xml.next() orelse return error.InvalidStructure;
        if (t.kind == .close and eq(t.name, "api")) break;
        const name = try t.require("name");
        if (eq(t.name, "sdk") and t.kind == .empty) {
            try sdks.append(alloc, .{
                .id = try number(try t.require("id")),
                .name = name,
                .shortname = try t.require("shortname"),
                .reference = try t.require("reference"),
            });
            continue;
        }
        if (!eq(t.name, "class") or t.kind == .close) return error.InvalidStructure;
        const api = try availability(alloc, &t, .{ .since = 1 });
        members.clearRetainingCapacity();
        if (t.kind == .open) {
            while (true) {
                const child = try xml.next() orelse return error.InvalidStructure;
                if (child.kind == .close and eq(child.name, "class")) break;
                try members.append(allocator, try readMember(alloc, &child, api));
            }
        }
        const slot = try classes.getOrPut(alloc, name);
        if (slot.found_existing) return error.DuplicateClass;
        slot.value_ptr.* = .{ .api = api, .module = t.get("module"), .members = try alloc.dupe(Member, members.items) };
    }
    if (try xml.next() != null) return error.InvalidStructure;
    return .{ .arena = arena, .classes = classes, .sdks = sdks.items };
}

pub fn deinit(self: *ApiVersions) void {
    self.arena.deinit();
    self.* = undefined;
}

const testing = std.testing;
const sample =
    \\<?xml version="1.0" encoding="utf-8"?>
    \\<api version="3">
    \\  <!-- SDK names can contain escaped characters -->
    \\  <sdk shortname="AD" id="1000000" name="A &amp; B" reference="android/os/X"/>
    \\  <class name="pkg/C" module="example" since="34" sdks="1000000:4,0:34" deprecated="38" removed="41">
    \\    <extends name="pkg/Base" removed="36"/>
    \\    <implements name="pkg/I" since="36"/>
    \\    <method name="&lt;init&gt;()V"/>
    \\    <method name="get(I)I" since="36"/>
    \\    <method name="get(J)I" since="35" sdks="1000000:10,0:35"/>
    \\    <field name="X" deprecated="37"/>
    \\  </class>
    \\  <class name='pkg/D' since='1'/>
    \\</api>
;

test "class defaults, SDK alternatives and exact JVM overloads" {
    var db = try parse(testing.allocator, sample);
    defer db.deinit();
    try testing.expectEqualStrings("A & B", db.sdks[0].name);
    const c = db.classes.get("pkg/C").?;
    try testing.expectEqualStrings("example", c.module.?);
    const ctor = c.method("<init>", "()V").?;
    try testing.expectEqual(34, ctor.since);
    try testing.expectEqual(1000000, ctor.sdks[0].id);
    try testing.expectEqual(4, ctor.sdks[0].version);
    try testing.expectEqual(0, ctor.sdks[1].id);
    const later = c.method("get", "(I)I").?;
    try testing.expectEqual(36, later.since);
    try testing.expectEqual(0, later.sdks.len);
    try testing.expectEqual(38, later.deprecated.?);
    try testing.expectEqual(10, c.method("get", "(J)I").?.sdks[0].version);
    try testing.expect(c.method("get", "(I)J") == null);
    try testing.expect(c.field("get") == null);
    try testing.expectEqual(37, c.field("X").?.deprecated.?);
    try testing.expectEqual(41, c.field("X").?.removed.?);
    try testing.expectEqual(.extends, c.members[0].kind);
    try testing.expectEqual(36, c.members[0].api.removed.?);
    try testing.expectEqual(.implements, c.members[1].kind);
    try testing.expectEqual(0, db.classes.get("pkg/D").?.members.len);
}

test "reject unsupported schemas, malformed values and broken nesting" {
    const start = "<api version='3'><class name='C' since='1'>";
    const end = "</class></api>";
    try testing.expectError(error.UnsupportedSchema, parse(testing.allocator, "<api version='9'></api>"));
    try testing.expectError(error.InvalidStructure, parse(testing.allocator, start ++ "</api>"));
    try testing.expectError(error.InvalidStructure, parse(testing.allocator, start));
    try testing.expectError(error.InvalidXml, parse(testing.allocator, start ++ "<field name='oops"));
    try testing.expectError(error.InvalidMethod, parse(testing.allocator, start ++ "<method name='get'/>" ++ end));
    try testing.expectError(error.InvalidNumber, parse(testing.allocator, start ++ "<field name='x' since='bad'/>" ++ end));
    try testing.expectError(error.InvalidSdk, parse(testing.allocator, start ++ "<field name='x' sdks='30'/>" ++ end));
    try testing.expectError(error.DuplicateAttribute, parse(testing.allocator, start ++ "<field name='x' name='y'/>" ++ end));
    try testing.expectError(error.UnsupportedEntity, parse(testing.allocator, start ++ "<field name='&bad;'/>" ++ end));
    try testing.expectError(error.DuplicateClass, parse(testing.allocator, start ++ "</class><class name='C'/></api>"));
}

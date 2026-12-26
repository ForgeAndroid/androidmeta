//! Shared binding input. All slices, including XML history, live until deinit.
const std = @import("std");
const Model = @This();
const Versions = @import("api_versions.zig");
const ClassFile = @import("../jvm/classfile.zig");
const Jar = @import("../jvm/jar.zig");
const descriptor = @import("../jvm/descriptor.zig");
const naming = @import("naming.zig");
pub const Qualification = naming.Qualification;
const Allocator = std.mem.Allocator;
const Bytes = []const u8;
const Api = Versions.Availability;
pub const Type = descriptor.Type;
pub const Signature = descriptor.Signature;

arena: std.heap.ArenaAllocator,
history: Versions,
classes: []const Class,
index: std.StringHashMapUnmanaged(usize),

pub const Class = struct {
    name: Bytes,
    flags: u16,
    super: ?Bytes,
    interfaces: []const Bytes,
    api: ?Api,
    module: ?Bytes,
    fields: []const Field,
    methods: []const Method,

    pub fn method(c: Class, name: Bytes, desc: Bytes) ?Method {
        for (c.methods) |m| if (eq(m.name, name) and eq(m.descriptor, desc)) return m;
        return null;
    }

    pub fn field(c: Class, name: Bytes) ?Field {
        for (c.fields) |f| if (eq(f.name, name)) return f;
        return null;
    }
};

pub const Field = struct {
    name: Bytes,
    flags: u16,
    descriptor: Bytes,
    type: Type,
    constant: ?ClassFile.Constant,
    api: ?Api,
};

pub const Method = struct {
    /// Class-relative path for Zig and fasmg. JVM lookup still uses name and descriptor.
    binding_name: Bytes = "",
    qualification: Qualification = .single,
    name: Bytes,
    flags: u16,
    descriptor: Bytes,
    signature: Signature,
    api: ?Api,
    /// XML declaration supplying the version, possibly an ancestor.
    source: ?Bytes,

    /// Formats each path component as a Zig identifier. Borrows binding_name.
    pub fn fmtZigName(self: Method) naming.ZigPath {
        return .{ .path = self.binding_name };
    }
};

pub fn find(self: *const Model, name: Bytes) ?*const Class {
    return &self.classes[self.index.get(name) orelse return null];
}

/// Copies XML and JAR metadata. Caller may release both inputs on return.
pub fn load(allocator: Allocator, reader: *std.Io.File.Reader, xml: Bytes) !Model {
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    var history = try Versions.parse(allocator, try alloc.dupe(u8, xml));
    errdefer history.deinit();
    var builder: Builder = .{ .alloc = alloc, .history = &history };
    try Jar.walk(allocator, reader, .{}, &builder, Builder.visit);
    const classes = builder.classes.items;
    std.mem.sort(Class, classes, {}, less(Class));
    var index: std.StringHashMapUnmanaged(usize) = .empty;
    for (classes, 0..) |c, i| {
        const slot = try index.getOrPut(alloc, c.name);
        if (slot.found_existing) return error.DuplicateClass;
        slot.value_ptr.* = i;
    }
    return .{ .arena = arena, .history = history, .classes = classes, .index = index };
}

pub fn deinit(self: *Model) void {
    self.history.deinit();
    self.arena.deinit();
    self.* = undefined;
}

fn eq(a: Bytes, b: Bytes) bool {
    return std.mem.eql(u8, a, b);
}

fn less(comptime T: type) fn (void, T, T) bool {
    return struct {
        fn compare(_: void, a: T, b: T) bool {
            if (@hasField(@TypeOf(a), "descriptor") and eq(a.name, b.name))
                return std.mem.lessThan(u8, a.descriptor, b.descriptor);
            return std.mem.lessThan(u8, a.name, b.name);
        }
    }.compare;
}

fn exposed(flags: u16) bool {
    return flags & 0x0005 != 0 and flags & 0x1000 == 0; // public or protected, excluding synthetic
}

const Builder = struct {
    alloc: Allocator,
    history: *const Versions,
    classes: std.ArrayList(Class) = .empty,

    fn copy(b: Builder, s: Bytes) !Bytes {
        return b.alloc.dupe(u8, s);
    }

    fn visit(b: *Builder, _: Bytes, c: *const ClassFile) !void {
        const name = try b.copy(c.name);
        const xml = b.history.classes.get(name);
        const interfaces = try b.alloc.alloc(Bytes, c.interfaces.len);
        for (interfaces, c.interfaces) |*out, in| out.* = try b.copy(in);
        const fields = try b.alloc.alloc(Field, c.fields.len);
        var nf: usize = 0;
        for (c.fields) |f| {
            if (!exposed(f.flags)) continue;
            const desc = try b.copy(f.descriptor);
            var constant = f.constant;
            if (constant) |v| if (v == .string) {
                constant = .{ .string = try b.copy(v.string) };
            };
            fields[nf] = .{
                .name = try b.copy(f.name),
                .descriptor = desc,
                .flags = f.flags,
                .type = try Type.field(desc),
                .constant = constant,
                .api = if (xml) |x| x.field(f.name) else null,
            };
            nf += 1;
        }
        const methods = try b.alloc.alloc(Method, c.methods.len);
        var nm: usize = 0;
        for (c.methods) |m| {
            if (!exposed(m.flags) or m.flags & 0x0040 != 0 or eq(m.name, "<clinit>")) continue;
            const desc = try b.copy(m.descriptor);
            const match = try resolve(b.alloc, b.history, name, m.name, desc, m.flags, 0);
            methods[nm] = .{
                .name = try b.copy(m.name),
                .descriptor = desc,
                .flags = m.flags,
                .signature = try Signature.parse(b.alloc, desc),
                .api = if (match) |hit| hit.api else null,
                .source = if (match) |hit| hit.source else null,
            };
            nm += 1;
        }
        std.mem.sort(Field, fields[0..nf], {}, less(Field));
        std.mem.sort(Method, methods[0..nm], {}, less(Method));
        try naming.assign(b.alloc, fields[0..nf], methods[0..nm]);
        try b.classes.append(b.alloc, .{
            .name = name,
            .flags = c.flags,
            .interfaces = interfaces,
            .super = if (c.super) |s| try b.copy(s) else null,
            .api = if (xml) |x| x.api else null,
            .module = if (xml) |x| x.module else null,
            .fields = fields[0..nf],
            .methods = methods[0..nm],
        });
    }
};

const Match = struct { source: Bytes, api: Api };

fn earlier(a: ?u32, b: ?u32) ?u32 {
    return @min(a orelse return b, b orelse return a);
}

// Metalava omits redundant overrides. Only follow current hierarchy edges,
// keeping the earliest usable path and never inheriting a constructor.
fn resolve(alloc: Allocator, db: *const Versions, owner: Bytes, name: Bytes, desc: Bytes, flags: u16, depth: usize) !?Match {
    if (depth >= 128) return error.InvalidHierarchy;
    const c = db.classes.get(owner) orelse return null;
    if (c.method(name, desc)) |api| return .{ .source = owner, .api = api };
    if (flags & 0x0008 != 0 or eq(name, "<init>")) return null;
    var best: ?Match = null;
    for (c.members) |edge| {
        if (edge.kind != .extends and edge.kind != .implements) continue;
        if (edge.api.removed != null) continue;
        var hit = try resolve(alloc, db, edge.name, name, desc, flags, depth + 1) orelse continue;
        if (hit.api.removed != null) continue;
        hit.api.since = @max(c.api.since, edge.api.since, hit.api.since);
        hit.api.deprecated = earlier(hit.api.deprecated, edge.api.deprecated);
        // An ancestor's extension alone cannot establish availability on the subclass.
        hit.api.sdks = try sharedSdks(alloc, hit.api.sdks, edge.api.sdks, hit.api.since);
        if (best == null or hit.api.since < best.?.api.since) best = hit;
    }
    return best;
}

fn sharedSdks(alloc: Allocator, method: []const Versions.Requirement, edge: []const Versions.Requirement, since: u32) ![]const Versions.Requirement {
    if (method.len == 0 or edge.len == 0) return &.{};
    var result: std.ArrayList(Versions.Requirement) = .empty;
    for (method) |m| {
        for (edge) |e| {
            if (m.id != e.id) continue;
            const version = if (m.id == 0) since else @max(m.version, e.version);
            try result.append(alloc, .{ .id = m.id, .version = version });
            break;
        }
    }
    return result.items;
}

const testing = std.testing;

test "owned model outlives archive reader and XML, with missing and historical classes" {
    const io = testing.io;
    var tmp = testing.tmpDir(.{});
    defer tmp.cleanup();
    try tmp.dir.writeFile(io, .{ .sub_path = "test.jar", .data = @embedFile("../jvm/sample.zip") });
    var model = blk: {
        const file = try tmp.dir.openFile(io, "test.jar", .{});
        defer file.close(io);
        var buffer: [4096]u8 = undefined;
        var reader = file.reader(io, &buffer);
        var xml = "<api version='3'><class name='B' module='abc' since='4'/><class name='Old' since='1' removed='4'/></api>".*;
        defer @memset(&xml, 0);
        break :blk try load(testing.allocator, &reader, &xml);
    };
    defer model.deinit();
    try testing.expectEqualStrings("A", model.classes[0].name);
    try testing.expect(model.find("A").?.api == null);
    try testing.expectEqualStrings("abc", model.find("B").?.module.?);
    try testing.expect(model.find("Old") == null);
    try testing.expectEqual(4, model.history.classes.get("Old").?.api.removed.?);
}

fn member(name: Bytes, desc: Bytes, flags: u16) ClassFile.Member {
    return .{ .name = name, .descriptor = desc, .flags = flags, .constant = null, .attributes = &.{} };
}

test "join descriptors and fields, bound inherited API by edges, exclude hidden members" {
    const xml =
        \\<api version="3">
        \\<class name="Child" since="10" sdks="30:6,0:10">
        \\  <extends name="Base" since="12" sdks="30:7,0:12"/>
        \\  <implements name="Old" removed="11"/>
        \\  <method name="get(J)V" since="22"/>
        \\  <field name="X" since="16"/>
        \\</class>
        \\<class name="Base" since="4" sdks="30:2,0:4">
        \\  <implements name="I"/>
        \\  <method name="&lt;init>()V"/>
        \\  <method name="staticFn()V"/>
        \\</class>
        \\<class name="I" since="1"><method name="get(I)V" since="8" sdks="30:4,0:8"/></class>
        \\<class name="Old" since="1"><method name="get(F)V"/></class>
        \\</api>
    ;
    var db = try Versions.parse(testing.allocator, xml);
    defer db.deinit();
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    var b: Builder = .{ .alloc = arena.allocator(), .history = &db };
    var text = "abc".*;
    var f = member("X", "Ljava/lang/String;", 0x19);
    f.constant = .{ .string = &text };
    const c: ClassFile = .{
        .arena = undefined,
        .major = 52,
        .minor = 0,
        .flags = 1,
        .name = "Child",
        .super = "Base",
        .interfaces = &.{},
        .attributes = &.{},
        .fields = &.{ f, member("private", "I", 2), member("volatile", "I", 0x41) },
        .methods = &.{ member("get", "(J)V", 1), member("get", "(I)V", 4), member("get", "(F)V", 1), member("<init>", "()V", 1), member("staticFn", "()V", 9), member("bridge", "()V", 0x41), member("synthetic", "()V", 0x1001) },
    };
    try b.visit("", &c);
    @memset(&text, 0);
    const child = b.classes.items[0];
    try testing.expectEqual(2, child.fields.len);
    try testing.expectEqual(5, child.methods.len);
    try testing.expectEqualStrings("abc", child.field("X").?.constant.?.string);
    try testing.expectEqual(16, child.field("X").?.api.?.since);
    try testing.expectEqual(22, child.method("get", "(J)V").?.api.?.since);
    const inherited = child.method("get", "(I)V").?;
    try testing.expectEqualStrings("I", inherited.source.?);
    try testing.expectEqual(12, inherited.api.?.since);
    try testing.expectEqual(7, inherited.api.?.sdks[0].version);
    try testing.expect(child.method("get", "(F)V").?.api == null);
    try testing.expect(child.method("<init>", "()V").?.api == null);
    try testing.expect(child.method("staticFn", "()V").?.api == null);
}

test "reject cycles when resolving a missing override" {
    var db = try Versions.parse(testing.allocator, "<api version='3'><class name='C' since='1'><extends name='C'/></class></api>");
    defer db.deinit();
    try testing.expectError(error.InvalidHierarchy, resolve(testing.allocator, &db, "C", "get", "()I", 1, 0));
}

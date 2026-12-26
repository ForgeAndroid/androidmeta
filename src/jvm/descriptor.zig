//! JVM descriptor views. Strings borrow the input descriptor.
const std = @import("std");
const Bytes = []const u8;

pub const Type = struct {
    pub const Kind = enum { boolean, byte, char, short, int, long, float, double, object, void };
    kind: Kind,
    dimensions: u8 = 0,
    class: ?Bytes = null,

    fn take(input: *Bytes, allow_void: bool) !Type {
        var dims: u8 = 0;
        while (input.len > 0 and input.*[0] == '[') {
            if (dims == 255) return error.InvalidDescriptor;
            dims += 1;
            input.* = input.*[1..];
        }
        if (input.len == 0) return error.InvalidDescriptor;
        const tag = input.*[0];
        input.* = input.*[1..];
        var class: ?Bytes = null;
        const kind: Kind = switch (tag) {
            'Z' => .boolean,
            'B' => .byte,
            'C' => .char,
            'S' => .short,
            'I' => .int,
            'J' => .long,
            'F' => .float,
            'D' => .double,
            'V' => if (allow_void and dims == 0) .void else return error.InvalidDescriptor,
            'L' => blk: {
                const end = std.mem.findScalar(u8, input.*, ';') orelse return error.InvalidDescriptor;
                const name = input.*[0..end];
                if (end == 0 or std.mem.findAny(u8, name, ".[") != null) return error.InvalidDescriptor;
                class = name;
                input.* = input.*[end + 1 ..];
                break :blk .object;
            },
            else => return error.InvalidDescriptor,
        };
        return .{ .kind = kind, .dimensions = dims, .class = class };
    }

    pub fn field(desc: Bytes) !Type {
        var input = desc;
        const result = try take(&input, false);
        if (input.len != 0) return error.InvalidDescriptor;
        return result;
    }
};

pub const Signature = struct {
    parameters: []const Type,
    result: Type,

    /// Caller owns the parameters slice. Class names borrow desc.
    pub fn parse(alloc: std.mem.Allocator, desc: Bytes) !Signature {
        if (desc.len == 0 or desc[0] != '(') return error.InvalidDescriptor;
        var input = desc[1..];
        var args: std.ArrayList(Type) = .empty;
        defer args.deinit(alloc);
        while (input.len > 0 and input[0] != ')') {
            try args.append(alloc, try Type.take(&input, false));
        }
        if (input.len == 0) return error.InvalidDescriptor;
        input = input[1..];
        const result = try Type.take(&input, true);
        if (input.len != 0) return error.InvalidDescriptor;
        return .{ .parameters = try args.toOwnedSlice(alloc), .result = result };
    }
};

test "typed JVM descriptors preserve array rank, object names and wide primitives" {
    const s = try Signature.parse(std.testing.allocator, "([[Lpkg/Outer$Inner;JD)[I");
    defer std.testing.allocator.free(s.parameters);
    try std.testing.expectEqualStrings("pkg/Outer$Inner", s.parameters[0].class.?);
    try std.testing.expectEqual(2, s.parameters[0].dimensions);
    try std.testing.expectEqual(.long, s.parameters[1].kind);
    try std.testing.expectEqual(.double, s.parameters[2].kind);
    try std.testing.expectEqual(1, s.result.dimensions);
    for ([_]Bytes{ "(V)V", "()[V", "(I", "()L;", "()JZ", "(Lfoo)V" }) |bad|
        try std.testing.expectError(error.InvalidDescriptor, Signature.parse(std.testing.allocator, bad));
    try std.testing.expectError(error.InvalidDescriptor, Type.field("V"));
}

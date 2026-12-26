// Restricted tokenizer for Metalava's attribute-only XML. No DTD or text nodes.
const std = @import("std");
const Xml = @This();
const Bytes = []const u8;

rest: Bytes,
alloc: std.mem.Allocator,

pub const Tag = struct {
    name: Bytes,
    kind: enum { open, close, empty },
    attrs: [12]struct { key: Bytes, value: Bytes } = undefined,
    len: usize = 0,

    pub fn get(t: *const Tag, key: Bytes) ?Bytes {
        for (t.attrs[0..t.len]) |a| if (std.mem.eql(u8, key, a.key)) return a.value;
        return null;
    }

    pub fn require(t: *const Tag, key: Bytes) !Bytes {
        const v = t.get(key) orelse return error.MissingAttribute;
        if (v.len == 0) return error.MissingAttribute;
        return v;
    }
};

fn consume(x: *Xml, prefix: Bytes) bool {
    if (!std.mem.startsWith(u8, x.rest, prefix)) return false;
    x.rest = x.rest[prefix.len..];
    return true;
}

fn space(x: *Xml) void {
    x.rest = std.mem.trimStart(u8, x.rest, " \r\n\t");
}

fn word(x: *Xml) !Bytes {
    const start = x.rest;
    while (x.rest.len > 0 and (std.ascii.isAlphanumeric(x.rest[0]) or x.rest[0] == '-' or x.rest[0] == '_')) x.rest = x.rest[1..];
    if (start.len == x.rest.len) return error.InvalidXml;
    return start[0 .. start.len - x.rest.len];
}

fn value(x: *Xml) !Bytes {
    if (x.rest.len == 0) return error.InvalidXml;
    const quote = x.rest[0];
    if (quote != '"' and quote != 39) return error.InvalidXml;
    x.rest = x.rest[1..];
    const end = std.mem.findScalar(u8, x.rest, quote) orelse return error.InvalidXml;
    var raw = x.rest[0..end];
    x.rest = x.rest[end + 1 ..];
    if (std.mem.findScalar(u8, raw, '<') != null) return error.InvalidXml;
    if (std.mem.findScalar(u8, raw, '&') == null) return raw;
    const out = try x.alloc.alloc(u8, raw.len);
    var n: usize = 0;
    while (raw.len != 0) : (n += 1) {
        if (raw[0] != '&') {
            out[n] = raw[0];
            raw = raw[1..];
            continue;
        }
        for ([_]Bytes{ "&lt;", "&gt;", "&amp;", "&quot;", "&apos;" }, "<>&\"'") |entity, ch| {
            if (std.mem.startsWith(u8, raw, entity)) {
                out[n] = ch;
                raw = raw[entity.len..];
                break;
            }
        } else return error.UnsupportedEntity;
    }
    return out[0..n];
}

pub fn next(x: *Xml) !?Tag {
    while (true) {
        x.space();
        if (x.rest.len == 0) return null;
        const delimiter: Bytes = if (x.consume("<!--")) "-->" else if (x.consume("<?xml ")) "?>" else break;
        const end = std.mem.find(u8, x.rest, delimiter) orelse return error.InvalidXml;
        x.rest = x.rest[end + delimiter.len ..];
    }
    if (!x.consume("<")) return error.InvalidXml;
    const closing = x.consume("/");
    var tag: Tag = .{ .name = try x.word(), .kind = if (closing) .close else .open };
    while (true) {
        const before = x.rest.len;
        x.space();
        if (x.consume(">")) return tag;
        if (closing) return error.InvalidXml;
        if (x.consume("/>")) {
            tag.kind = .empty;
            return tag;
        }
        if (before == x.rest.len or tag.len == tag.attrs.len) return error.InvalidXml;
        const key = try x.word();
        if (tag.get(key) != null) return error.DuplicateAttribute;
        x.space();
        if (!x.consume("=")) return error.InvalidXml;
        x.space();
        tag.attrs[tag.len] = .{ .key = key, .value = try x.value() };
        tag.len += 1;
    }
}

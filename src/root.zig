pub const Arsc = @import("android/arsc.zig");
pub const Zig = @import("gen/zig.zig");
pub const Fasmg = @import("gen/fasmg.zig");
pub const Model = @import("android/model.zig");
pub const ApiVersions = @import("android/api_versions.zig");
pub const ClassFile = @import("jvm/classfile.zig");
pub const Jar = @import("jvm/jar.zig");

test {
    _ = Arsc;
    _ = @import("gen/attributes.zig");
    _ = Zig;
    _ = Fasmg;
    _ = Model;
    _ = ApiVersions;
    _ = ClassFile;
    _ = Jar;
}

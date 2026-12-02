pub const packages = struct {
    pub const @"zlib-0.0.0-oos5cKmJAADVZuui2vqU6-OiGop85wegiTB3gmJFIBXJ" = struct {
        pub const build_root = "zig-pkg/zlib-0.0.0-oos5cKmJAADVZuui2vqU6-OiGop85wegiTB3gmJFIBXJ";
        pub const build_zig = @import("zlib-0.0.0-oos5cKmJAADVZuui2vqU6-OiGop85wegiTB3gmJFIBXJ");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "zlib", "zlib-0.0.0-oos5cKmJAADVZuui2vqU6-OiGop85wegiTB3gmJFIBXJ" },
};

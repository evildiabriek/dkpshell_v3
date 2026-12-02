const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const exe = b.addExecutable(.{
        .name = "dkpshell_v3",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    const dep = b.dependency("zlib", .{
        .target = target,
        .optimize = optimize,
    });
    exe.root_module.addImport("zlib", dep.module("zlib"));
    b.installArtifact(exe);
}
const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const giflib = b.addLibrary(.{
      .name = "giflib",
      .linkage = .static,
      .root_module = b.createModule(.{
        .target = target,
        .optimize = optimize,
      })
    });
    
    giflib.addCSourceFiles(.{
        .files = &.{
            "dgif_lib.c",
            "egif_lib.c",
            "gifalloc.c",
            "gif_err.c",
            "gif_font.c",
            "gif_hash.c",
            "openbsd-reallocarray.c",
        } ,
        .flags = &.{
            "-std=gnu99",
            "-fPIC",
            "-Wall",
            "-Wno-format-truncation",
        }
    });
    
    giflib.linkLibC();
    giflib.installHeadersDirectory(b.path("."), "", .{});

    b.installArtifact(giflib);
}
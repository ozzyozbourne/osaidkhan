const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const gfm = b.dependency("cmark_gfm", .{ .target = target, .optimize = optimize });

    const module = b.createModule(.{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    module.linkLibrary(gfm.artifact("cmark-gfm"));
    module.linkLibrary(gfm.artifact("cmark-gfm-extensions"));

    const exe = b.addExecutable(.{ .name = "blog", .root_module = module });
    b.installArtifact(exe);

    // `zig build run` builds the site, `zig build run -- serve` previews it.
    const run = b.addRunArtifact(exe);
    run.setCwd(b.path("."));
    run.addPassthruArgs();
    b.step("run", "Build the site into out/").dependOn(&run.step);

    const tests = b.addTest(.{ .root_module = module });
    b.step("test", "Run the tests").dependOn(&b.addRunArtifact(tests).step);
}

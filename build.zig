const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const module = b.createModule(.{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    module.addIncludePath(b.path("vendor/cmark-gfm"));
    module.addCSourceFiles(.{ .root = b.path("vendor/cmark-gfm"), .files = cmark_files, .flags = &.{"-std=c99"} });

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

const cmark_files: []const []const u8 = &.{
    "arena.c",
    "autolink.c",
    "blocks.c",
    "buffer.c",
    "cmark.c",
    "cmark_ctype.c",
    "commonmark.c",
    "core-extensions.c",
    "ext_scanners.c",
    "footnotes.c",
    "houdini_href_e.c",
    "houdini_html_e.c",
    "houdini_html_u.c",
    "html.c",
    "inlines.c",
    "iterator.c",
    "latex.c",
    "linked_list.c",
    "man.c",
    "map.c",
    "node.c",
    "plaintext.c",
    "plugin.c",
    "references.c",
    "registry.c",
    "render.c",
    "scanners.c",
    "strikethrough.c",
    "syntax_extension.c",
    "table.c",
    "tagfilter.c",
    "tasklist.c",
    "utf8.c",
    "xml.c",
};

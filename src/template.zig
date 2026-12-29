//! Layouts are HTML files with `{{name}}` in them. There is no logic: lists and links are made in main.zig.
const std = @import("std");
const article = @import("article.zig");
const highlight = @import("highlight.zig");
const Allocator = std.mem.Allocator;

pub const Value = struct {
    []const u8, // name
    union(enum) { text: []const u8, html: []const u8 }, // text is escaped, html is not
};

/// `path` is only for the error about a name which is not in `values`.
pub fn render(gpa: Allocator, path: []const u8, src: []const u8, values: []const Value, errors: *article.Errors) ![]const u8 {
    var out: std.Io.Writer.Allocating = .init(gpa);
    const w = &out.writer;
    var at: usize = 0;
    scan: while (std.mem.indexOfPos(u8, src, at, "{{")) |start| {
        try w.writeAll(src[at..start]);
        const end = std.mem.indexOfPos(u8, src, start, "}}") orelse {
            try fail(gpa, path, src, start, "this `{{` is never closed", errors);
            at = src.len;
            break;
        };
        at = end + 2;
        const name = std.mem.trim(u8, src[start + 2 .. end], " ");
        for (values) |v| if (std.mem.eql(u8, v[0], name)) {
            switch (v[1]) {
                .text => |s| try highlight.escape(w, s),
                .html => |s| try w.writeAll(s),
            }
            continue :scan;
        };
        var msg: std.ArrayList(u8) = .empty;
        try msg.print(gpa, "unknown name `{s}`; this layout has", .{name});
        for (values) |v| try msg.print(gpa, " {s}", .{v[0]});
        try fail(gpa, path, src, start, msg.items, errors);
    }
    try w.writeAll(src[at..]);
    return out.written();
}

fn fail(gpa: Allocator, path: []const u8, src: []const u8, at: usize, msg: []const u8, errors: *article.Errors) !void {
    const line_start = if (std.mem.lastIndexOfScalar(u8, src[0..at], '\n')) |i| i + 1 else 0;
    try errors.append(gpa, .{ .path = path, .line = 1 + std.mem.count(u8, src[0..at], "\n"), .col = at - line_start + 1, .msg = msg });
}

test render {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    var errors: article.Errors = .empty;
    const values = [_]Value{ .{ "a", .{ .text = "1 < 2" } }, .{ "b", .{ .html = "<br>" } } };
    try std.testing.expectEqualStrings("[1 &lt; 2]<br>", try render(arena.allocator(), "x", "[{{a}}]{{ b }}", &values, &errors));
    try std.testing.expectEqual(0, errors.items.len);
    _ = try render(arena.allocator(), "x", "one\n  {{zork}}", &values, &errors);
    try std.testing.expectEqual(1, errors.items.len);
    try std.testing.expectEqual(2, errors.items[0].line);
    try std.testing.expectEqual(3, errors.items[0].col);
}

//! One article: front matter, `$math$` extraction, cmark-gfm, then our own
//! renderer over cmark's AST, which puts each note where it is referenced.
const std = @import("std");
const c = @import("c.zig");
const highlight = @import("highlight.zig");
const Allocator = std.mem.Allocator;
const Writer = std.Io.Writer;

pub const Error = struct { path: []const u8, line: usize, col: usize, msg: []const u8 };
pub const Errors = std.ArrayList(Error);

pub const Equation = struct {
    src: []const u8,
    display: bool,
    line: usize,
    col: usize, // column of the first byte after the `$`
    html: []const u8 = "",
};

pub const Article = struct {
    path: []const u8,
    slug: []const u8,
    title: []const u8 = "",
    date: []const u8 = "",
    summary: []const u8 = "",
    series: []const u8 = "",
    draft: bool = false,
    text: []const u8 = "", // Markdown, with equations replaced by placeholders
    first_line: usize = 1, // line of the file on which `text` starts
    equations: []Equation = &.{},
    notes: std.StringArrayHashMapUnmanaged(usize) = .empty, // label -> line of its definition
    html: []const u8 = "",
    demos: std.StringArrayHashMapUnmanaged(void) = .empty, // scripts to load
};

// Placeholders are U+E000 <index> U+E001, private-use characters cmark leaves alone.
const open = "\u{E000}";
const close = "\u{E001}";

pub fn parse(gpa: Allocator, path: []const u8, src: []const u8, errors: *Errors) !Article {
    var a: Article = .{ .path = path, .slug = std.fs.path.stem(path) };
    var body: usize = 0;
    if (std.mem.startsWith(u8, src, "---\n")) {
        var line: usize = 1;
        var it = std.mem.splitScalar(u8, src, '\n');
        _ = it.next();
        while (it.next()) |l| {
            line += 1;
            if (std.mem.eql(u8, l, "---")) break;
            const colon = std.mem.indexOfScalar(u8, l, ':') orelse {
                try errors.append(gpa, .{ .path = path, .line = line, .col = 1, .msg = "expected `key: value` in the front matter" });
                continue;
            };
            const key = l[0..colon];
            const value = std.mem.trim(u8, l[colon + 1 ..], " \r");
            inline for (.{ "title", "date", "summary", "series" }) |f| {
                if (std.mem.eql(u8, key, f)) {
                    @field(a, f) = value;
                    break;
                }
            } else if (std.mem.eql(u8, key, "draft")) {
                a.draft = std.mem.eql(u8, value, "true");
            } else try errors.append(gpa, .{ .path = path, .line = line, .col = 1, .msg = try std.fmt.allocPrint(gpa, "unknown front matter key `{s}`", .{key}) });
        }
        if (it.index == null) try errors.append(gpa, .{ .path = path, .line = 1, .col = 1, .msg = "the front matter has no closing `---`" });
        body = it.index orelse src.len;
        a.first_line = line + 1;
    }
    if (a.title.len == 0) try errors.append(gpa, .{ .path = path, .line = 1, .col = 1, .msg = "the article has no `title`" });
    try extract(gpa, &a, src[body..], errors);
    return a;
}

/// Replaces equations with placeholders, so that Markdown never sees `_`, `*` or `|` in them.
/// Code is skipped. The number of lines is kept, so cmark's line numbers stay right.
fn extract(gpa: Allocator, a: *Article, src: []const u8, errors: *Errors) !void {
    var out: std.ArrayList(u8) = .empty;
    var eqs: std.ArrayList(Equation) = .empty;
    var refs: std.ArrayList(Error) = .empty; // cmark would leave an undefined [^note] as text
    var i: usize = 0;
    var line = a.first_line;
    var line_start: usize = 0;
    while (i < src.len) {
        const from = i;
        if (i == line_start) {
            const rest = src[i..];
            const t = std.mem.trimStart(u8, rest, " ");
            const fence: []const u8 = if (std.mem.startsWith(u8, t, "```")) "```" else "~~~";
            if (std.mem.startsWith(u8, t, fence)) {
                var it = std.mem.splitScalar(u8, rest, '\n');
                _ = it.next();
                while (it.next()) |l| if (std.mem.startsWith(u8, std.mem.trimStart(u8, l, " "), fence)) break;
                i += it.index orelse rest.len;
            } else if (std.mem.startsWith(u8, rest, "[^")) {
                if (std.mem.indexOfScalar(u8, rest, ']')) |e| if (e + 1 < rest.len and rest[e + 1] == ':')
                    try a.notes.put(gpa, rest[2..e], line);
            }
        }
        if (i == from) switch (src[i]) {
            '\\' => i = @min(i + 2, src.len),
            '[' => {
                if (i + 2 < src.len and src[i + 1] == '^') if (std.mem.indexOfAnyPos(u8, src, i, "]\n")) |e| {
                    if (src[e] == ']') try refs.append(gpa, .{ .path = a.path, .line = line, .col = i - line_start + 1, .msg = src[i + 2 .. e] });
                };
                i += 1;
            },
            '`' => {
                const n = std.mem.indexOfNonePos(u8, src, i, "`") orelse src.len;
                const ticks = src[i..n];
                const stop = std.mem.indexOfPos(u8, src, n, "\n\n") orelse src.len;
                i = if (std.mem.indexOfPos(u8, src[0..stop], n, ticks)) |e| e + ticks.len else n;
            },
            '$' => {
                const eq_start = i + 1;
                var in_string = false;
                var j = eq_start;
                const end: ?usize = while (j < src.len) : (j += 1) switch (src[j]) {
                    '\\' => j += 1,
                    '"' => in_string = !in_string,
                    '$' => if (!in_string) break j,
                    '\n' => if (j + 1 < src.len and src[j + 1] == '\n') break null,
                    else => {},
                } else null;
                const col = i - line_start + 1;
                const e = end orelse {
                    try errors.append(gpa, .{ .path = a.path, .line = line, .col = col, .msg = "this `$` (or a \"string\" in the equation) is never closed; write `\\$` for a dollar sign" });
                    i += 1;
                    continue;
                };
                const eq = src[eq_start..e];
                if (std.mem.indexOf(u8, eq, "//") != null or std.mem.indexOf(u8, eq, "/*") != null)
                    try errors.append(gpa, .{ .path = a.path, .line = line, .col = col, .msg = "Typst comments are not allowed in equations" });
                try out.print(gpa, open ++ "{d}" ++ close, .{eqs.items.len});
                const blank = std.ascii.isWhitespace;
                try eqs.append(gpa, .{
                    .src = eq,
                    .display = eq.len > 1 and blank(eq[0]) and blank(eq[eq.len - 1]),
                    .line = line,
                    .col = col + 1,
                });
                i = e + 1;
                for (src[from..i], from..) |ch, k| if (ch == '\n') {
                    try out.append(gpa, '\n');
                    line += 1;
                    line_start = k + 1;
                };
                continue;
            },
            else => i += 1,
        };
        try out.appendSlice(gpa, src[from..i]);
        for (src[from..i], from..) |ch, k| if (ch == '\n') {
            line += 1;
            line_start = k + 1;
        };
    }
    for (refs.items) |ref| if (!a.notes.contains(ref.msg)) {
        try errors.append(gpa, ref);
        errors.items[errors.items.len - 1].msg = try std.fmt.allocPrint(gpa, "the note `[^{s}]` is not defined", .{ref.msg});
    };
    a.text = out.items;
    a.equations = eqs.items;
}

pub const Site = struct {
    articles: []const Article,
    static: std.Io.Dir,
    io: std.Io,
};

pub fn render(gpa: Allocator, a: *Article, site: Site, errors: *Errors) !void {
    c.cmark_gfm_core_extensions_ensure_registered();
    const parser = c.cmark_parser_new(c.CMARK_OPT_FOOTNOTES | c.CMARK_OPT_SMART | c.CMARK_OPT_UNSAFE) orelse return error.OutOfMemory;
    defer c.cmark_parser_free(parser);
    for ([_][*:0]const u8{ "table", "strikethrough" }) |name|
        _ = c.cmark_parser_attach_syntax_extension(parser, c.cmark_find_syntax_extension(name));
    c.cmark_parser_feed(parser, a.text.ptr, a.text.len);
    const doc = c.cmark_parser_finish(parser) orelse return error.OutOfMemory;
    defer c.cmark_node_free(doc);
    var out: Writer.Allocating = .init(gpa);
    var r: Renderer = .{ .gpa = gpa, .a = a, .site = site, .errors = errors, .w = &out.writer };
    try r.children(doc);
    for (a.notes.keys(), a.notes.values()) |label, line| if (!r.used.contains(label))
        try errors.append(gpa, .{ .path = a.path, .line = line, .col = 1, .msg = try std.fmt.allocPrint(gpa, "the note `[^{s}]` is never referenced", .{label}) });
    a.html = out.written();
}

const Node = *c.cmark_node;

const Renderer = struct {
    gpa: Allocator,
    a: *Article,
    site: Site,
    errors: *Errors,
    w: *Writer,
    used: std.StringArrayHashMapUnmanaged(usize) = .empty, // label -> number, 0 for a margin note
    number: usize = 0,
    in_note: bool = false,
    line: usize = 0, // of the innermost node that knows its line

    fn fail(r: *Renderer, comptime fmt: []const u8, args: anytype) !void {
        try r.errors.append(r.gpa, .{ .path = r.a.path, .line = r.line, .col = 1, .msg = try std.fmt.allocPrint(r.gpa, fmt, args) });
    }

    fn children(r: *Renderer, n: Node) anyerror!void {
        var child = c.cmark_node_first_child(n);
        while (child) |ch| : (child = c.cmark_node_next(ch)) try r.node(ch);
    }

    fn wrap(r: *Renderer, tag: []const u8, n: Node) !void {
        try r.w.print("<{s}>", .{tag});
        try r.children(n);
        try r.w.print("</{s}>", .{tag});
    }

    fn str(p: ?[*:0]const u8) []const u8 {
        return if (p) |s| std.mem.span(s) else "";
    }

    fn node(r: *Renderer, n: Node) anyerror!void {
        const w = r.w;
        const start = c.cmark_node_get_start_line(n);
        if (start > 0) r.line = @as(usize, @intCast(start)) + r.a.first_line - 1;
        const literal = str(c.cmark_node_get_literal(n));
        const kind = c.cmark_node_get_type(n);
        switch (kind) {
            c.CMARK_NODE_PARAGRAPH => if (r.in_note) {
                try w.writeAll("<span class=\"para\">");
                try r.children(n);
                try w.writeAll("</span>");
            } else if (r.isBlockOnly(n)) {
                try r.children(n);
                try w.writeByte('\n');
            } else if (r.isTight(n)) {
                try r.children(n);
            } else {
                try r.wrap("p", n);
                try w.writeByte('\n');
            },
            c.CMARK_NODE_HEADING => {
                const level = @max(2, c.cmark_node_get_heading_level(n)); // the title is the only <h1>
                try w.print("<h{d} id=\"", .{level});
                try r.slug(n);
                try w.writeAll("\">");
                try r.children(n);
                try w.print("</h{d}>\n", .{level});
            },
            c.CMARK_NODE_CODE_BLOCK => {
                const lang = str(c.cmark_node_get_fence_info(n));
                const code = try r.restore(literal);
                try w.writeAll(if (r.in_note) "<code class=\"block\">" else "<pre><code>");
                try highlight.write(w, lang, code);
                try w.writeAll(if (r.in_note) "</code>" else "</code></pre>\n");
            },
            c.CMARK_NODE_BLOCK_QUOTE, c.CMARK_NODE_LIST, c.CMARK_NODE_ITEM, c.CMARK_NODE_THEMATIC_BREAK => {
                // a <ul> inside the <span> inside the <p> would end the <p> early
                if (r.in_note) return r.fail("lists, quotes and rules are not supported in a note", .{});
                if (kind == c.CMARK_NODE_THEMATIC_BREAK) return w.writeAll("<hr>\n");
                if (kind == c.CMARK_NODE_LIST and c.cmark_node_get_list_type(n) == c.CMARK_ORDERED_LIST and c.cmark_node_get_list_start(n) != 1) {
                    try w.print("<ol start=\"{d}\">", .{c.cmark_node_get_list_start(n)});
                    try r.children(n);
                    return w.writeAll("</ol>\n");
                }
                try r.wrap(if (kind == c.CMARK_NODE_BLOCK_QUOTE) "blockquote" else if (kind == c.CMARK_NODE_ITEM) "li" else if (c.cmark_node_get_list_type(n) == c.CMARK_ORDERED_LIST) "ol" else "ul", n);
                try w.writeByte('\n');
            },
            c.CMARK_NODE_HTML_BLOCK, c.CMARK_NODE_HTML_INLINE => {
                try r.checkDemos(literal);
                try w.writeAll(try r.restore(literal));
            },
            c.CMARK_NODE_FOOTNOTE_DEFINITION => {}, // written at its reference
            c.CMARK_NODE_FOOTNOTE_REFERENCE => try r.note(n),
            c.CMARK_NODE_TEXT => try r.text(literal),
            c.CMARK_NODE_SOFTBREAK => try w.writeByte('\n'),
            c.CMARK_NODE_LINEBREAK => try w.writeAll("<br>"),
            c.CMARK_NODE_CODE => {
                try w.writeAll("<code>");
                try highlight.escape(w, try r.restore(literal));
                try w.writeAll("</code>");
            },
            c.CMARK_NODE_EMPH => try r.wrap("em", n),
            c.CMARK_NODE_STRONG => try r.wrap("strong", n),
            c.CMARK_NODE_LINK => {
                try w.writeAll("<a href=\"");
                try highlight.escape(w, try r.link(str(c.cmark_node_get_url(n))));
                try w.writeAll("\">");
                try r.children(n);
                try w.writeAll("</a>");
            },
            c.CMARK_NODE_IMAGE => {
                const url = str(c.cmark_node_get_url(n));
                if (std.mem.indexOf(u8, url, "://") == null)
                    r.site.static.access(r.site.io, url, .{}) catch try r.fail("there is no static/{s}", .{url});
                try w.writeAll("<img src=\"");
                try highlight.escape(w, url);
                try w.writeAll("\" alt=\"");
                try highlight.escape(w, str(c.cmark_node_get_literal(c.cmark_node_first_child(n) orelse n)));
                try w.writeAll("\">");
            },
            else => if (kind == c.CMARK_NODE_TABLE) {
                if (r.in_note) return r.fail("tables are not supported in a note", .{});
                try r.wrap("table", n);
            } else if (kind == c.CMARK_NODE_TABLE_ROW) {
                try r.wrap("tr", n);
            } else if (kind == c.CMARK_NODE_TABLE_CELL) {
                try r.wrap(if (c.cmark_gfm_extensions_get_table_row_is_header(c.cmark_node_parent(n).?) != 0) "th" else "td", n);
            } else if (kind == c.CMARK_NODE_STRIKETHROUGH) {
                try r.wrap("del", n);
            } else try r.fail("unsupported Markdown: {s}", .{str(c.cmark_node_get_type_string(n))}),
        }
    }

    /// A numbered `[^note]`, or an unnumbered margin note for `[^-note]`.
    fn note(r: *Renderer, n: Node) !void {
        const def = c.cmark_node_parent_footnote_def(n) orelse return r.fail("a note without a definition", .{});
        const label = str(c.cmark_node_get_literal(def));
        if (r.in_note) return r.fail("a note cannot refer to the note `[^{s}]`", .{label});
        const margin = label.len > 0 and label[0] == '-';
        const seen = try r.used.getOrPut(r.gpa, label);
        if (seen.found_existing) return r.fail("the note `[^{s}]` is referenced twice", .{label});
        if (!margin) r.number += 1;
        seen.value_ptr.* = if (margin) 0 else r.number;
        const id = r.used.count();
        if (margin) {
            try r.w.print("<label for=\"n{d}\" class=\"margin-toggle\">&#8853;</label><input type=\"checkbox\" id=\"n{d}\" class=\"margin-toggle\"><span class=\"marginnote\">", .{ id, id });
        } else {
            try r.w.print("<label for=\"n{d}\" class=\"margin-toggle sidenote-number\">{d}</label><input type=\"checkbox\" id=\"n{d}\" class=\"margin-toggle\"><span class=\"sidenote\"><sup>{d}</sup> ", .{ id, r.number, id, r.number });
        }
        const line = r.line;
        r.in_note = true;
        try r.children(def);
        r.in_note = false;
        r.line = line;
        try r.w.writeAll("</span>");
    }

    fn text(r: *Renderer, s: []const u8) !void {
        var rest = s;
        while (std.mem.indexOf(u8, rest, open)) |i| {
            const e = std.mem.indexOfPos(u8, rest, i, close).?;
            try highlight.escape(r.w, rest[0..i]);
            const k = try std.fmt.parseInt(usize, rest[i + open.len .. e], 10);
            try r.w.writeAll(r.a.equations[k].html);
            rest = rest[e + close.len ..];
        }
        try highlight.escape(r.w, rest);
    }

    /// Puts the source of equations back, for code and HTML that `extract` did not recognise.
    fn restore(r: *Renderer, s: []const u8) ![]const u8 {
        if (std.mem.indexOf(u8, s, open) == null) return s;
        var out: std.ArrayList(u8) = .empty;
        var rest = s;
        while (std.mem.indexOf(u8, rest, open)) |i| {
            const e = std.mem.indexOfPos(u8, rest, i, close).?;
            const k = try std.fmt.parseInt(usize, rest[i + open.len .. e], 10);
            try out.print(r.gpa, "{s}${s}$", .{ rest[0..i], r.a.equations[k].src });
            rest = rest[e + close.len ..];
        }
        try out.appendSlice(r.gpa, rest);
        return out.items;
    }

    /// Whether a paragraph is in a list without blank lines, and so should not be a <p>.
    fn isTight(_: *Renderer, n: Node) bool {
        const item = c.cmark_node_parent(n) orelse return false;
        if (c.cmark_node_get_type(item) != c.CMARK_NODE_ITEM) return false;
        return c.cmark_node_get_list_tight(c.cmark_node_parent(item).?) != 0;
    }

    /// Whether a paragraph holds nothing but demos, and so should not be a <p>.
    fn isBlockOnly(_: *Renderer, n: Node) bool {
        const first = c.cmark_node_first_child(n) orelse return false;
        const last = c.cmark_node_last_child(n) orelse return false;
        const s = str(c.cmark_node_get_literal(first));
        return c.cmark_node_get_type(first) == c.CMARK_NODE_HTML_INLINE and
            c.cmark_node_get_type(last) == c.CMARK_NODE_HTML_INLINE and demoName(s) != null;
    }

    fn demoName(s: []const u8) ?[]const u8 {
        if (s.len < 2 or s[0] != '<' or !std.ascii.isAlphabetic(s[1])) return null;
        const e = std.mem.indexOfAnyPos(u8, s, 1, " />\n\t") orelse return null;
        return if (std.mem.indexOfScalar(u8, s[1..e], '-') != null) s[1..e] else null;
    }

    /// `<x-demo>` needs static/demos/x-demo.js, which the page then loads.
    fn checkDemos(r: *Renderer, s: []const u8) !void {
        var i: usize = 0;
        while (std.mem.indexOfScalarPos(u8, s, i, '<')) |k| : (i = k + 1) {
            const name = demoName(s[k..]) orelse continue;
            const file = try std.fmt.allocPrint(r.gpa, "demos/{s}.js", .{name});
            r.site.static.access(r.site.io, file, .{}) catch return r.fail("unknown demo <{s}>: there is no static/{s}", .{ name, file });
            try r.a.demos.put(r.gpa, file, {});
        }
    }

    /// `[x](other.md#part)` links to an article, which has to exist.
    fn link(r: *Renderer, url: []const u8) ![]const u8 {
        const hash = std.mem.indexOfScalar(u8, url, '#') orelse url.len;
        if (std.mem.indexOf(u8, url, "://") != null or !std.mem.endsWith(u8, url[0..hash], ".md")) return url;
        const slug_ = url[0 .. hash - 3];
        for (r.site.articles) |other| if (std.mem.eql(u8, other.slug, slug_))
            return std.fmt.allocPrint(r.gpa, "{s}.html{s}", .{ slug_, url[hash..] });
        try r.fail("link to an article that does not exist: {s}", .{url});
        return url;
    }

    /// The id of a heading: its text in lower case with dashes, and without its equations.
    fn slug(r: *Renderer, n: Node) !void {
        var plain: std.ArrayList(u8) = .empty;
        try r.plainText(n, &plain);
        var dash = false;
        var any = false;
        var in_equation = false;
        var i: usize = 0;
        while (i < plain.items.len) : (i += 1) {
            const ch = plain.items[i];
            if (std.mem.startsWith(u8, plain.items[i..], open)) in_equation = true;
            if (std.mem.startsWith(u8, plain.items[i..], close)) in_equation = false;
            if (in_equation or !std.ascii.isAlphanumeric(ch)) {
                dash = any;
                continue;
            }
            if (dash) try r.w.writeByte('-');
            dash = false;
            any = true;
            try r.w.writeByte(std.ascii.toLower(ch));
        }
    }

    fn plainText(r: *Renderer, n: Node, out: *std.ArrayList(u8)) !void {
        try out.appendSlice(r.gpa, str(c.cmark_node_get_literal(n)));
        var child = c.cmark_node_first_child(n);
        while (child) |ch| : (child = c.cmark_node_next(ch)) try r.plainText(ch, out);
    }
};

test "equations are taken out, code and escaped dollars are not" {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    var errors: Errors = .empty;
    const a = try parse(arena.allocator(), "x.md",
        \\---
        \\title: T
        \\---
        \\One $x_1$, `$y$`, \$5 and
        \\$ a
        \\  b $
        \\
    , &errors);
    try std.testing.expectEqual(0, errors.items.len);
    try std.testing.expectEqual(2, a.equations.len);
    try std.testing.expectEqualStrings("x_1", a.equations[0].src);
    try std.testing.expect(!a.equations[0].display and a.equations[1].display);
    try std.testing.expectEqual(4, a.equations[0].line);
    try std.testing.expectEqual(6, a.equations[0].col);
    try std.testing.expectEqual(5, a.equations[1].line);
}

test "mistakes are reported where they are" {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    var errors: Errors = .empty;
    _ = try parse(arena.allocator(), "x.md", "---\ntitle: T\n---\nA note[^no] and $x", &errors);
    try std.testing.expectEqual(2, errors.items.len);
    try std.testing.expectEqual(17, errors.items[0].col);
    try std.testing.expectEqual(7, errors.items[1].col);
    for (errors.items) |e| try std.testing.expectEqual(4, e.line);
}

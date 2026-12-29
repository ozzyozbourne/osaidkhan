//! blog build | serve [port]: articles/*.md, layouts/*.html, static/** and math.typ into out/.
const std = @import("std");
const article = @import("article.zig");
const highlight = @import("highlight.zig");
const math = @import("math.zig");
const template = @import("template.zig");
const Allocator = std.mem.Allocator;
const Io = std.Io;
const Dir = Io.Dir;

const site_title = "Osaid Khan";
const preview_dir = ".cache/preview";

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    const cmd = if (args.len > 1) args[1] else "build";
    if (std.mem.eql(u8, cmd, "serve")) {
        const port = if (args.len > 2) try std.fmt.parseInt(u16, args[2], 10) else 8137;
        return serve(init.gpa, init.io, port);
    }
    if (!std.mem.eql(u8, cmd, "build")) {
        std.debug.print("usage: blog build | serve [port]\n", .{});
        std.process.exit(2);
    }
    const errors = build(init.arena.allocator(), init.io, false) catch |e| switch (e) {
        error.NoTypst => std.process.exit(1), // math.zig has said so
        else => return e,
    };
    if (errors.len > 0) std.process.exit(1);
}

/// Returns the errors as text, already printed. With any error, out/ is left as it was.
fn build(gpa: Allocator, io: Io, live: bool) ![]const u8 {
    const t0 = Io.Clock.awake.now(io);
    const cwd = Dir.cwd();
    var errors: article.Errors = .empty;
    var sources: std.StringHashMapUnmanaged([]const u8) = .empty;

    var articles: std.ArrayList(article.Article) = .empty;
    var dir = try cwd.openDir(io, "articles", .{ .iterate = true });
    defer dir.close(io);
    var it = dir.iterate();
    while (try it.next(io)) |e| {
        if (e.kind != .file or !std.mem.endsWith(u8, e.name, ".md")) continue;
        const path = try std.fmt.allocPrint(gpa, "articles/{s}", .{e.name});
        const src = try cwd.readFileAlloc(io, path, gpa, .unlimited);
        try sources.put(gpa, path, src);
        const a = try article.parse(gpa, path, src, &errors);
        if (!a.draft or live) try articles.append(gpa, a);
    }
    std.mem.sort(article.Article, articles.items, {}, struct {
        fn older(_: void, a: article.Article, b: article.Article) bool {
            const o = std.mem.order(u8, a.date, b.date);
            return if (o == .eq) std.mem.lessThan(u8, a.slug, b.slug) else o == .lt;
        }
    }.older);

    const prelude = cwd.readFileAlloc(io, "math.typ", gpa, .unlimited) catch "";
    const stats = try math.run(gpa, io, articles.items, prelude, &errors);
    var static = try cwd.openDir(io, "static", .{ .iterate = true });
    defer static.close(io);
    for (articles.items) |*a| try article.render(gpa, a, .{ .articles = articles.items, .static = static, .io = io }, &errors);

    var layouts: [3][]const u8 = undefined;
    const layout_paths = [_][]const u8{ "layouts/base.html", "layouts/article.html", "layouts/index.html" };
    for (&layouts, layout_paths) |*l, path| {
        l.* = try cwd.readFileAlloc(io, path, gpa, .unlimited);
        try sources.put(gpa, path, l.*);
    }
    const Page = struct { name: []const u8, html: []const u8 };
    var pages: std.ArrayList(Page) = .empty;
    const live_script = if (live) "<script src=\"live.js\" defer></script>" else "";
    for (articles.items) |*a| {
        var scripts: Io.Writer.Allocating = .init(gpa);
        for (a.demos.keys()) |demo| try scripts.writer.print("<script type=\"module\" src=\"{s}\"></script>\n  ", .{demo});
        try scripts.writer.writeAll(live_script);
        const s = try series(gpa, articles.items, a);
        const body = try template.render(gpa, layout_paths[1], layouts[1], &.{
            .{ "site", .{ .text = site_title } },
            .{ "title", .{ .text = a.title } },
            .{ "date", .{ .text = a.date } },
            .{ "series", .{ .html = s.heading } },
            .{ "content", .{ .html = a.html } },
            .{ "series_nav", .{ .html = s.nav } },
        }, &errors);
        try pages.append(gpa, .{
            .name = try std.fmt.allocPrint(gpa, "{s}.html", .{a.slug}),
            .html = try base(gpa, layout_paths[0], layouts[0], a.title, scripts.written(), body, &errors),
        });
    }
    const home = try template.render(gpa, layout_paths[2], layouts[2], &.{
        .{ "site", .{ .text = site_title } },
        .{ "articles", .{ .html = try list(gpa, articles.items) } },
    }, &errors);
    try pages.append(gpa, .{ .name = "index.html", .html = try base(gpa, layout_paths[0], layouts[0], site_title, live_script, home, &errors) });

    var text: Io.Writer.Allocating = .init(gpa);
    std.mem.sort(article.Error, errors.items, {}, struct {
        fn before(_: void, a: article.Error, b: article.Error) bool {
            const o = std.mem.order(u8, a.path, b.path);
            return if (o == .eq) a.line < b.line or (a.line == b.line and a.col < b.col) else o == .lt;
        }
    }.before);
    for (errors.items, 0..) |e, i| {
        if (i > 0) { // a mistake in base.html is found once for each page
            const p = errors.items[i - 1];
            if (std.mem.eql(u8, e.path, p.path) and e.line == p.line and e.col == p.col and std.mem.eql(u8, e.msg, p.msg)) continue;
        }
        try text.writer.print("{s}:{d}:{d}: error: {s}\n", .{ e.path, e.line, e.col, e.msg });
        var lines = std.mem.splitScalar(u8, sources.get(e.path) orelse continue, '\n');
        for (1..e.line) |_| _ = lines.next();
        try text.writer.print("    {s}\n", .{lines.next() orelse ""});
        try text.writer.splatByteAll(' ', e.col + 3);
        try text.writer.writeAll("^\n");
    }

    if (text.written().len > 0) {
        std.debug.print("{s}", .{text.written()});
        return text.written();
    }

    // the preview has drafts and the reload script in it, which must not be published
    const out_dir = if (live) preview_dir else "out";
    if (!live) try cwd.deleteTree(io, out_dir); // so that a renamed article does not stay behind
    try cwd.createDirPath(io, out_dir);
    var out = try cwd.openDir(io, out_dir, .{});
    defer out.close(io);
    for (pages.items) |p| try out.writeFile(io, .{ .sub_path = p.name, .data = p.html });
    try out.writeFile(io, .{ .sub_path = "typst.css", .data = stats.css });
    var walker = try static.walk(gpa);
    while (try walker.next(io)) |e| if (e.kind == .file) {
        if (!live and std.mem.eql(u8, e.path, "live.js")) continue;
        _ = try static.updateFile(io, e.path, out, e.path, .{});
    };
    const ms = @divFloor(t0.untilNow(io, .awake).toMicroseconds(), 100);
    std.debug.print("{d} articles, {d} equations ({d} compiled in {d} typst runs), {d}.{d} ms\n", .{ articles.items.len, stats.total, stats.compiled, stats.runs, @divFloor(ms, 10), @mod(ms, 10) });
    return "";
}

fn base(gpa: Allocator, path: []const u8, layout: []const u8, title: []const u8, scripts: []const u8, body: []const u8, errors: *article.Errors) ![]const u8 {
    return template.render(gpa, path, layout, &.{
        .{ "title", .{ .text = title } },
        .{ "scripts", .{ .html = scripts } },
        .{ "body", .{ .html = body } },
    }, errors);
}

/// The list on the front page, newest first.
fn list(gpa: Allocator, articles: []const article.Article) ![]const u8 {
    var out: Io.Writer.Allocating = .init(gpa);
    const w = &out.writer;
    try w.writeAll("<ul class=\"articles\">\n");
    var i = articles.len;
    while (i > 0) {
        i -= 1;
        const a = articles[i];
        try w.writeAll("<li>");
        try link(w, "", a, "");
        inline for (.{ "summary", "date" }) |field| if (@field(a, field).len > 0) {
            try w.writeAll("<span class=\"" ++ field ++ "\">");
            try highlight.escape(w, @field(a, field));
            try w.writeAll("</span>");
        };
        try w.writeAll("</li>\n");
    }
    try w.writeAll("</ul>");
    return out.written();
}

fn link(w: *Io.Writer, before: []const u8, a: article.Article, after: []const u8) !void {
    try w.writeAll("<a href=\"");
    try highlight.escape(w, a.slug);
    try w.print(".html\">{s}", .{before});
    try highlight.escape(w, a.title);
    try w.print("{s}</a>", .{after});
}

/// "Part 1 of ..." and the links to the neighbours, or nothing for an article on its own.
fn series(gpa: Allocator, articles: []const article.Article, a: *const article.Article) !struct { heading: []const u8 = "", nav: []const u8 = "" } {
    if (a.series.len == 0) return .{};
    var part: usize = 0; // 0 until `a` is reached
    var before: usize = 0;
    var prev: ?article.Article = null;
    var next: ?article.Article = null;
    for (articles) |*other| {
        if (!std.mem.eql(u8, other.series, a.series)) continue;
        if (other == a) {
            part = before + 1;
        } else if (part == 0) {
            before += 1;
            prev = other.*;
        } else {
            next = other.*;
            break;
        }
    }
    var heading: Io.Writer.Allocating = .init(gpa);
    var nav: Io.Writer.Allocating = .init(gpa);
    try heading.writer.print("<p class=\"series\">Part {d} of <em>", .{part});
    try highlight.escape(&heading.writer, a.series);
    try heading.writer.writeAll("</em></p>");
    try nav.writer.writeAll("<nav class=\"parts\"><span>");
    if (prev) |p| try link(&nav.writer, "← ", p, "");
    try nav.writer.writeAll("</span><span>");
    if (next) |p| try link(&nav.writer, "", p, " →");
    try nav.writer.writeAll("</span></nav>");
    return .{ .heading = heading.written(), .nav = nav.written() };
}

// Live preview: the pages ask for /__live twice a second, and reload when the version changes.

const Live = struct { version: usize = 0, errors: []const u8 = "", lock: Io.Mutex = .init };

fn serve(gpa: Allocator, io: Io, port: u16) !void {
    var live: Live = .{};
    const address: Io.net.IpAddress = .{ .ip4 = .loopback(port) };
    var server = try address.listen(io, .{ .reuse_address = true });
    std.debug.print("http://localhost:{d}/\n", .{port});
    var accepting = try io.concurrent(accept, .{ gpa, io, &server, &live });
    defer accepting.cancel(io);
    var last: u64 = 0;
    while (true) : (try io.sleep(.fromMilliseconds(150), .awake)) {
        const now = fingerprint(gpa, io) catch continue;
        if (now == last) continue;
        last = now;
        var arena: std.heap.ArenaAllocator = .init(gpa);
        defer arena.deinit();
        const errors = build(arena.allocator(), io, true) catch |e| @errorName(e);
        try live.lock.lock(io);
        defer live.lock.unlock(io);
        gpa.free(live.errors);
        live.errors = try gpa.dupe(u8, errors);
        live.version += 1;
    }
}

fn fingerprint(gpa: Allocator, io: Io) !u64 {
    var h = std.hash.Wyhash.init(0);
    for ([_][]const u8{ "articles", "layouts", "static" }) |name| {
        var dir = try Dir.cwd().openDir(io, name, .{ .iterate = true });
        defer dir.close(io);
        var walker = try dir.walk(gpa);
        defer walker.deinit();
        while (try walker.next(io)) |e| if (e.kind == .file) {
            const st = try dir.statFile(io, e.path, .{});
            h.update(e.path);
            h.update(std.mem.asBytes(&st.mtime.nanoseconds));
        };
    }
    if (Dir.cwd().statFile(io, "math.typ", .{})) |st| h.update(std.mem.asBytes(&st.mtime.nanoseconds)) else |_| {}
    return h.final();
}

fn accept(gpa: Allocator, io: Io, server: *Io.net.Server, live: *Live) void {
    var group: Io.Group = .init;
    defer group.cancel(io);
    while (true) {
        const stream = server.accept(io) catch return;
        group.concurrent(io, respond, .{ gpa, io, stream, live }) catch stream.close(io);
    }
}

fn respond(gpa: Allocator, io: Io, stream: Io.net.Stream, live: *Live) void {
    defer stream.close(io);
    handle(gpa, io, stream, live) catch {};
}

fn handle(gpa: Allocator, io: Io, stream: Io.net.Stream, live: *Live) !void {
    var rbuf: [16 * 1024]u8 = undefined;
    var wbuf: [4096]u8 = undefined;
    var reader = stream.reader(io, &rbuf);
    var writer = stream.writer(io, &wbuf);
    var http: std.http.Server = .init(&reader.interface, &writer.interface);
    var req = try http.receiveHead();
    const path = req.head.target[1 .. std.mem.indexOfScalar(u8, req.head.target, '?') orelse req.head.target.len];
    if (std.mem.eql(u8, path, "__live")) {
        try live.lock.lock(io);
        defer live.lock.unlock(io);
        const body = try std.fmt.allocPrint(gpa, "{d}\n{s}", .{ live.version, live.errors });
        defer gpa.free(body);
        return req.respond(body, .{ .keep_alive = false });
    }
    const file = if (path.len == 0) "index.html" else path;
    if (std.mem.indexOf(u8, file, "..") != null) return req.respond("", .{ .status = .bad_request, .keep_alive = false });
    var out = try Dir.cwd().openDir(io, preview_dir, .{});
    defer out.close(io);
    const data = out.readFileAlloc(io, file, gpa, .unlimited) catch return req.respond("not found", .{ .status = .not_found, .keep_alive = false });
    defer gpa.free(data);
    const types = .{ .{ ".html", "text/html; charset=utf-8" }, .{ ".css", "text/css" }, .{ ".js", "text/javascript" }, .{ ".woff2", "font/woff2" }, .{ ".svg", "image/svg+xml" }, .{ ".png", "image/png" } };
    const mime = inline for (types) |t| {
        if (std.mem.endsWith(u8, file, t[0])) break t[1];
    } else "application/octet-stream";
    try req.respond(data, .{ .keep_alive = false, .extra_headers = &.{.{ .name = "content-type", .value = mime }} });
}

test {
    _ = article;
    _ = template;
}

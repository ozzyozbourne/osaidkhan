//! Typst equations to MathML: every equation missing from the cache goes into one Typst run.
const std = @import("std");
const article = @import("article.zig");
const Allocator = std.mem.Allocator;
const Io = std.Io;
const Dir = Io.Dir;

const batch_path = ".cache/batch.typ";
const cache_path = ".cache/math";
const marker = "<div class=\"tfm\">";

const Hash = [32]u8;

fn hashOf(eq: article.Equation, prelude: []const u8, version: []const u8) Hash {
    var h = std.crypto.hash.sha2.Sha256.init(.{});
    h.update(version);
    h.update(prelude);
    h.update(if (eq.display) "\x00d" else "\x00i");
    h.update(eq.src);
    return h.finalResult();
}

pub const Stats = struct { total: usize = 0, compiled: usize = 0, runs: usize = 0, css: []const u8 = "" };

/// The cache is one file: Typst's stylesheet, then a hash, a length and MathML for each equation.
/// It is written anew from the equations in use, so it does not grow without end.
pub fn run(gpa: Allocator, io: Io, articles: []article.Article, prelude: []const u8, errors: *article.Errors) !Stats {
    const cwd = Dir.cwd();
    try cwd.createDirPath(io, ".cache");
    const version = (std.process.run(gpa, io, .{ .argv = &.{ "typst", "--version" } }) catch |e| {
        std.debug.print("cannot run typst ({t}); is it installed? https://github.com/typst/typst\n", .{e});
        return error.NoTypst;
    }).stdout;

    var cache: std.AutoHashMapUnmanaged(Hash, []const u8) = .empty;
    var stats: Stats = .{};
    if (cwd.readFileAlloc(io, cache_path, gpa, .unlimited)) |data| {
        var i: usize = 0;
        while (i + 40 <= data.len) {
            const len: usize = @intCast(std.mem.readInt(u64, data[i + 32 ..][0..8], .little));
            if (i + 40 + len > data.len) break; // cut short
            const value = data[i + 40 ..][0..len];
            if (i == 0) stats.css = value else try cache.put(gpa, data[i..][0..32].*, value);
            i += 40 + len;
        }
    } else |_| {}

    const Pending = struct { hash: Hash, path: []const u8, eq: *article.Equation, line: usize = 0, bad: bool = false };
    var pending: std.ArrayList(Pending) = .empty;
    var seen: std.AutoHashMapUnmanaged(Hash, void) = .empty;
    for (articles) |a| for (a.equations) |*eq| {
        stats.total += 1;
        const h = hashOf(eq.*, prelude, version);
        if (cache.contains(h) or (try seen.getOrPut(gpa, h)).found_existing) continue;
        try pending.append(gpa, .{ .hash = h, .path = a.path, .eq = eq });
    };

    // Typst stops at the first error in evaluation, so the equations it complains about
    // are left out and it is run again, until every bad equation has been reported.
    while (pending.items.len > 0) {
        var typ: std.ArrayList(u8) = .empty;
        try typ.appendSlice(gpa, prelude);
        try typ.append(gpa, '\n');
        var line = 1 + std.mem.count(u8, typ.items, "\n");
        for (pending.items) |*p| if (!p.bad) {
            p.line = line + 1;
            // the equation starts at column 2 of its own line, after the `$`
            try typ.print(gpa, "#html.elem(\"div\", attrs: (class: \"tfm\"),\n${s}$)\n", .{p.eq.src});
            line += 2 + std.mem.count(u8, p.eq.src, "\n");
        };
        try cwd.writeFile(io, .{ .sub_path = batch_path, .data = typ.items });
        stats.runs += 1;
        const res = try std.process.run(gpa, io, .{ .argv = &.{ "typst", "compile", "--root", ".", "--features", "html", "--format", "html", "--diagnostic-format", "short", batch_path, "-" } });
        if (res.term == .exited and res.term.exited == 0) {
            const css_start = std.mem.indexOf(u8, res.stdout, "<style>");
            const css_end = std.mem.indexOf(u8, res.stdout, "</style>");
            if (css_start != null and css_end != null) stats.css = res.stdout[css_start.? + 7 .. css_end.?];
            var it = std.mem.splitSequence(u8, res.stdout, marker);
            _ = it.next();
            for (pending.items) |p| if (!p.bad) {
                const part = it.next() orelse return error.UnexpectedTypstOutput;
                const e = std.mem.lastIndexOf(u8, part, "</math>") orelse return error.UnexpectedTypstOutput;
                try cache.put(gpa, p.hash, part[0 .. e + 7]);
                stats.compiled += 1;
            };
            break;
        }
        var found = false;
        var it = std.mem.splitScalar(u8, res.stderr, '\n');
        while (it.next()) |l| {
            const at = std.mem.indexOf(u8, l, ": error: ") orelse continue;
            var pos = std.mem.splitBackwardsScalar(u8, l[0..at], ':');
            const col = std.fmt.parseInt(usize, pos.first(), 10) catch continue;
            const row = std.fmt.parseInt(usize, pos.next() orelse continue, 10) catch continue;
            for (pending.items) |*p| {
                const rows = std.mem.count(u8, p.eq.src, "\n");
                if (p.bad or row < p.line or row > p.line + rows) continue;
                p.bad = true;
                found = true;
                const first = row == p.line;
                try errors.append(gpa, .{
                    .path = p.path,
                    .line = p.eq.line + row - p.line,
                    .col = if (first) p.eq.col + (col -| 1) else col + 1,
                    .msg = try std.fmt.allocPrint(gpa, "typst: {s}", .{l[at + 9 ..]}),
                });
            }
        }
        if (!found) {
            std.debug.print("{s}", .{res.stderr});
            try errors.append(gpa, .{ .path = batch_path, .line = 1, .col = 1, .msg = "typst failed, see above (is math.typ right?)" });
            break;
        }
    }

    var out: std.ArrayList(u8) = .empty;
    try record(gpa, &out, @splat(0), stats.css);
    seen.clearRetainingCapacity();
    for (articles) |a| for (a.equations) |*eq| {
        const h = hashOf(eq.*, prelude, version);
        eq.html = cache.get(h) orelse continue;
        if (!(try seen.getOrPut(gpa, h)).found_existing) try record(gpa, &out, h, eq.html);
    };
    try cwd.writeFile(io, .{ .sub_path = cache_path, .data = out.items });
    return stats;
}

fn record(gpa: Allocator, out: *std.ArrayList(u8), h: Hash, value: []const u8) !void {
    var len: [8]u8 = undefined;
    std.mem.writeInt(u64, &len, value.len, .little);
    try out.appendSlice(gpa, &h);
    try out.appendSlice(gpa, &len);
    try out.appendSlice(gpa, value);
}

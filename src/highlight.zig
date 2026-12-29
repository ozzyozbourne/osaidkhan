//! A lexer good enough for C-like languages: comments, strings, numbers, keywords.
const std = @import("std");
const Writer = std.Io.Writer;

const zig = "addrspace align allowzero and anyerror anyframe anytype asm break callconv catch comptime const continue defer else enum errdefer error export extern false fn for if inline linksection noalias noinline null nosuspend opaque or orelse packed pub resume return struct suspend switch test threadlocal true try undefined union unreachable usize u8 u32 i32 f32 f64 bool void var volatile while";
const c_like = "auto bool break case char const constexpr continue default do double else enum extern false float for goto if inline int long nullptr NULL register restrict return short signed sizeof static struct switch true typedef union unsigned void volatile while uniform in out layout vec2 vec3 vec4 mat4 __global__ __device__ __host__ __shared__ kernel fn let var f32 u32 i32";

pub fn escape(w: *Writer, s: []const u8) !void {
    for (s) |ch| switch (ch) {
        '&' => try w.writeAll("&amp;"),
        '<' => try w.writeAll("&lt;"),
        '>' => try w.writeAll("&gt;"),
        '"' => try w.writeAll("&quot;"),
        else => try w.writeByte(ch),
    };
}

pub fn write(w: *Writer, lang: []const u8, code: []const u8) !void {
    const eql = std.mem.eql;
    const keywords = if (eql(u8, lang, "zig")) zig else for ([_][]const u8{ "c", "cpp", "cuda", "glsl", "wgsl", "hlsl", "metal" }) |l| {
        if (eql(u8, lang, l)) break c_like;
    } else return escape(w, code);
    var i: usize = 0;
    while (i < code.len) {
        const start = i;
        var class: []const u8 = "";
        const ch = code[i];
        if (std.mem.startsWith(u8, code[i..], "//")) {
            i = std.mem.indexOfScalarPos(u8, code, i, '\n') orelse code.len;
            class = "co";
        } else if (std.mem.startsWith(u8, code[i..], "/*")) {
            i = if (std.mem.indexOfPos(u8, code, i, "*/")) |e| e + 2 else code.len;
            class = "co";
        } else if (ch == '"' or ch == '\'') {
            i += 1;
            while (i < code.len and code[i] != ch and code[i] != '\n') i += if (code[i] == '\\') 2 else 1;
            i = @min(i + 1, code.len);
            class = "st";
        } else if (std.ascii.isDigit(ch)) {
            while (i < code.len and !std.mem.startsWith(u8, code[i..], "..") and
                (std.ascii.isAlphanumeric(code[i]) or code[i] == '.' or code[i] == '_')) i += 1;
            class = "nu";
        } else if (std.ascii.isAlphabetic(ch) or ch == '_' or ch == '@' or ch == '#') {
            i += 1;
            while (i < code.len and (std.ascii.isAlphanumeric(code[i]) or code[i] == '_')) i += 1;
            if (ch == '@' or ch == '#') class = "bu";
            var it = std.mem.splitScalar(u8, keywords, ' ');
            while (it.next()) |k| if (eql(u8, k, code[start..i])) {
                class = "kw";
            };
        } else i += 1;
        if (class.len > 0) try w.print("<span class=\"{s}\">", .{class});
        try escape(w, code[start..i]);
        if (class.len > 0) try w.writeAll("</span>");
    }
}

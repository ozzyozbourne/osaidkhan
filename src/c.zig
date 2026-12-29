const __root = @This();
pub const __builtin = @import("std").zig.c_translation.builtins;
pub const __helpers = @import("std").zig.c_translation.helpers;
pub const ptrdiff_t = c_long;
pub const wchar_t = c_int;
pub const max_align_t = extern struct {
    __aro_max_align_ll: c_longlong = 0,
    __aro_max_align_ld: c_longdouble = 0,
};
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint = 0,
    unnamed_1: c_uint = 0,
    unnamed_2: ?*anyopaque = null,
    unnamed_3: ?*anyopaque = null,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
pub const va_list = __builtin_va_list;
pub const __gnuc_va_list = __builtin_va_list;
pub const __u_char = u8;
pub const __u_short = c_ushort;
pub const __u_int = c_uint;
pub const __u_long = c_ulong;
pub const __int8_t = i8;
pub const __uint8_t = u8;
pub const __int16_t = c_short;
pub const __uint16_t = c_ushort;
pub const __int32_t = c_int;
pub const __uint32_t = c_uint;
pub const __int64_t = c_long;
pub const __uint64_t = c_ulong;
pub const __int_least8_t = __int8_t;
pub const __uint_least8_t = __uint8_t;
pub const __int_least16_t = __int16_t;
pub const __uint_least16_t = __uint16_t;
pub const __int_least32_t = __int32_t;
pub const __uint_least32_t = __uint32_t;
pub const __int_least64_t = __int64_t;
pub const __uint_least64_t = __uint64_t;
pub const __quad_t = c_long;
pub const __u_quad_t = c_ulong;
pub const __intmax_t = c_long;
pub const __uintmax_t = c_ulong;
pub const __dev_t = c_ulong;
pub const __uid_t = c_uint;
pub const __gid_t = c_uint;
pub const __ino_t = c_ulong;
pub const __ino64_t = c_ulong;
pub const __mode_t = c_uint;
pub const __nlink_t = c_ulong;
pub const __off_t = c_long;
pub const __off64_t = c_long;
pub const __pid_t = c_int;
pub const __fsid_t = extern struct {
    __val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __clock_t = c_long;
pub const __rlim_t = c_ulong;
pub const __rlim64_t = c_ulong;
pub const __id_t = c_uint;
pub const __time_t = c_long;
pub const __useconds_t = c_uint;
pub const __suseconds_t = c_long;
pub const __suseconds64_t = c_long;
pub const __daddr_t = c_int;
pub const __key_t = c_int;
pub const __clockid_t = c_int;
pub const __timer_t = ?*anyopaque;
pub const __blksize_t = c_long;
pub const __blkcnt_t = c_long;
pub const __blkcnt64_t = c_long;
pub const __fsblkcnt_t = c_ulong;
pub const __fsblkcnt64_t = c_ulong;
pub const __fsfilcnt_t = c_ulong;
pub const __fsfilcnt64_t = c_ulong;
pub const __fsword_t = c_long;
pub const __ssize_t = c_long;
pub const __syscall_slong_t = c_long;
pub const __syscall_ulong_t = c_ulong;
pub const __loff_t = __off64_t;
pub const __caddr_t = [*c]u8;
pub const __intptr_t = c_long;
pub const __socklen_t = c_uint;
pub const __sig_atomic_t = c_int;
const union_unnamed_2 = extern union {
    __wch: c_uint,
    __wchb: [4]u8,
};
pub const __mbstate_t = extern struct {
    __count: c_int = 0,
    __value: union_unnamed_2 = @import("std").mem.zeroes(union_unnamed_2),
};
pub const struct__G_fpos_t = extern struct {
    __pos: __off_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos_t = struct__G_fpos_t;
pub const struct__G_fpos64_t = extern struct {
    __pos: __off64_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos64_t = struct__G_fpos64_t;
pub const struct__IO_marker = opaque {};
pub const _IO_lock_t = anyopaque;
pub const struct__IO_codecvt = opaque {};
pub const struct__IO_wide_data = opaque {};
pub const struct__IO_FILE = extern struct {
    _flags: c_int = 0,
    _IO_read_ptr: [*c]u8 = null,
    _IO_read_end: [*c]u8 = null,
    _IO_read_base: [*c]u8 = null,
    _IO_write_base: [*c]u8 = null,
    _IO_write_ptr: [*c]u8 = null,
    _IO_write_end: [*c]u8 = null,
    _IO_buf_base: [*c]u8 = null,
    _IO_buf_end: [*c]u8 = null,
    _IO_save_base: [*c]u8 = null,
    _IO_backup_base: [*c]u8 = null,
    _IO_save_end: [*c]u8 = null,
    _markers: ?*struct__IO_marker = null,
    _chain: [*c]struct__IO_FILE = null,
    _fileno: c_int = 0,
    _flags2: c_int = 0,
    _old_offset: __off_t = 0,
    _cur_column: c_ushort = 0,
    _vtable_offset: i8 = 0,
    _shortbuf: [1]u8 = @import("std").mem.zeroes([1]u8),
    _lock: ?*_IO_lock_t = null,
    _offset: __off64_t = 0,
    _codecvt: ?*struct__IO_codecvt = null,
    _wide_data: ?*struct__IO_wide_data = null,
    _freeres_list: [*c]struct__IO_FILE = null,
    _freeres_buf: ?*anyopaque = null,
    __pad5: usize = 0,
    _mode: c_int = 0,
    _unused2: [20]u8 = @import("std").mem.zeroes([20]u8),
    pub const fclose = __root.fclose;
    pub const fflush = __root.fflush;
    pub const fflush_unlocked = __root.fflush_unlocked;
    pub const setbuf = __root.setbuf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuffer = __root.setbuffer;
    pub const setlinebuf = __root.setlinebuf;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const fgetc_unlocked = __root.fgetc_unlocked;
    pub const getw = __root.getw;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const clearerr = __root.clearerr;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const clearerr_unlocked = __root.clearerr_unlocked;
    pub const feof_unlocked = __root.feof_unlocked;
    pub const ferror_unlocked = __root.ferror_unlocked;
    pub const fileno = __root.fileno;
    pub const fileno_unlocked = __root.fileno_unlocked;
    pub const pclose = __root.pclose;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const __uflow = __root.__uflow;
    pub const __overflow = __root.__overflow;
    pub const cmark_parse_file = __root.cmark_parse_file;
    pub const unlocked = __root.fflush_unlocked;
    pub const uflow = __root.__uflow;
    pub const overflow = __root.__overflow;
    pub const file = __root.cmark_parse_file;
};
pub const __FILE = struct__IO_FILE;
pub const FILE = struct__IO_FILE;
pub const cookie_read_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_write_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]const u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_seek_function_t = fn (__cookie: ?*anyopaque, __pos: [*c]__off64_t, __w: c_int) callconv(.c) c_int;
pub const cookie_close_function_t = fn (__cookie: ?*anyopaque) callconv(.c) c_int;
pub const struct__IO_cookie_io_functions_t = extern struct {
    read: ?*const cookie_read_function_t = null,
    write: ?*const cookie_write_function_t = null,
    seek: ?*const cookie_seek_function_t = null,
    close: ?*const cookie_close_function_t = null,
};
pub const cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const off_t = __off_t;
pub const fpos_t = __fpos_t;
pub extern var stdin: [*c]FILE;
pub extern var stdout: [*c]FILE;
pub extern var stderr: [*c]FILE;
pub extern fn remove(__filename: [*c]const u8) c_int;
pub extern fn rename(__old: [*c]const u8, __new: [*c]const u8) c_int;
pub extern fn renameat(__oldfd: c_int, __old: [*c]const u8, __newfd: c_int, __new: [*c]const u8) c_int;
pub extern fn fclose(__stream: [*c]FILE) c_int;
pub extern fn tmpfile() [*c]FILE;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpnam_r(__s: [*c]u8) [*c]u8;
pub extern fn tempnam(__dir: [*c]const u8, __pfx: [*c]const u8) [*c]u8;
pub extern fn fflush(__stream: [*c]FILE) c_int;
pub extern fn fflush_unlocked(__stream: [*c]FILE) c_int;
pub extern fn fopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8) [*c]FILE;
pub extern fn freopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8, noalias __stream: [*c]FILE) [*c]FILE;
pub extern fn fdopen(__fd: c_int, __modes: [*c]const u8) [*c]FILE;
pub extern fn fopencookie(noalias __magic_cookie: ?*anyopaque, noalias __modes: [*c]const u8, __io_funcs: cookie_io_functions_t) [*c]FILE;
pub extern fn fmemopen(__s: ?*anyopaque, __len: usize, __modes: [*c]const u8) [*c]FILE;
pub extern fn open_memstream(__bufloc: [*c][*c]u8, __sizeloc: [*c]usize) [*c]FILE;
pub extern fn setbuf(noalias __stream: [*c]FILE, noalias __buf: [*c]u8) void;
pub extern fn setvbuf(noalias __stream: [*c]FILE, noalias __buf: [*c]u8, __modes: c_int, __n: usize) c_int;
pub extern fn setbuffer(noalias __stream: [*c]FILE, noalias __buf: [*c]u8, __size: usize) void;
pub extern fn setlinebuf(__stream: [*c]FILE) void;
pub extern fn fprintf(noalias __stream: [*c]FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn printf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfprintf(noalias __s: [*c]FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vprintf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn snprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vsnprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vasprintf(noalias __ptr: [*c][*c]u8, noalias __f: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn __asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn vdprintf(__fd: c_int, noalias __fmt: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn dprintf(__fd: c_int, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias __stream: [*c]FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn scanf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(noalias __s: [*c]FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vscanf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn fgetc(__stream: [*c]FILE) c_int;
pub extern fn getc(__stream: [*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn getc_unlocked(__stream: [*c]FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn fgetc_unlocked(__stream: [*c]FILE) c_int;
pub extern fn fputc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putchar(__c: c_int) c_int;
pub extern fn fputc_unlocked(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putc_unlocked(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putchar_unlocked(__c: c_int) c_int;
pub extern fn getw(__stream: [*c]FILE) c_int;
pub extern fn putw(__w: c_int, __stream: [*c]FILE) c_int;
pub extern fn fgets(noalias __s: [*c]u8, __n: c_int, noalias __stream: [*c]FILE) [*c]u8;
pub extern fn __getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn getline(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn fputs(noalias __s: [*c]const u8, noalias __stream: [*c]FILE) c_int;
pub extern fn puts(__s: [*c]const u8) c_int;
pub extern fn ungetc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn fread(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fwrite(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __s: [*c]FILE) usize;
pub extern fn fread_unlocked(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fwrite_unlocked(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fseek(__stream: [*c]FILE, __off: c_long, __whence: c_int) c_int;
pub extern fn ftell(__stream: [*c]FILE) c_long;
pub extern fn rewind(__stream: [*c]FILE) void;
pub extern fn fseeko(__stream: [*c]FILE, __off: __off_t, __whence: c_int) c_int;
pub extern fn ftello(__stream: [*c]FILE) __off_t;
pub extern fn fgetpos(noalias __stream: [*c]FILE, noalias __pos: [*c]fpos_t) c_int;
pub extern fn fsetpos(__stream: [*c]FILE, __pos: [*c]const fpos_t) c_int;
pub extern fn clearerr(__stream: [*c]FILE) void;
pub extern fn feof(__stream: [*c]FILE) c_int;
pub extern fn ferror(__stream: [*c]FILE) c_int;
pub extern fn clearerr_unlocked(__stream: [*c]FILE) void;
pub extern fn feof_unlocked(__stream: [*c]FILE) c_int;
pub extern fn ferror_unlocked(__stream: [*c]FILE) c_int;
pub extern fn perror(__s: [*c]const u8) void;
pub extern fn fileno(__stream: [*c]FILE) c_int;
pub extern fn fileno_unlocked(__stream: [*c]FILE) c_int;
pub extern fn pclose(__stream: [*c]FILE) c_int;
pub extern fn popen(__command: [*c]const u8, __modes: [*c]const u8) [*c]FILE;
pub extern fn ctermid(__s: [*c]u8) [*c]u8;
pub extern fn flockfile(__stream: [*c]FILE) void;
pub extern fn ftrylockfile(__stream: [*c]FILE) c_int;
pub extern fn funlockfile(__stream: [*c]FILE) void;
pub extern fn __uflow([*c]FILE) c_int;
pub extern fn __overflow([*c]FILE, c_int) c_int;
pub const int_least8_t = __int_least8_t;
pub const int_least16_t = __int_least16_t;
pub const int_least32_t = __int_least32_t;
pub const int_least64_t = __int_least64_t;
pub const uint_least8_t = __uint_least8_t;
pub const uint_least16_t = __uint_least16_t;
pub const uint_least32_t = __uint_least32_t;
pub const uint_least64_t = __uint_least64_t;
pub const int_fast8_t = i8;
pub const int_fast16_t = c_long;
pub const int_fast32_t = c_long;
pub const int_fast64_t = c_long;
pub const uint_fast8_t = u8;
pub const uint_fast16_t = c_ulong;
pub const uint_fast32_t = c_ulong;
pub const uint_fast64_t = c_ulong;
pub const intmax_t = __intmax_t;
pub const uintmax_t = __uintmax_t;
pub extern fn cmark_markdown_to_html(text: [*c]const u8, len: usize, options: c_int) [*c]u8;
pub const CMARK_NODE_NONE: c_int = 0;
pub const CMARK_NODE_DOCUMENT: c_int = 32769;
pub const CMARK_NODE_BLOCK_QUOTE: c_int = 32770;
pub const CMARK_NODE_LIST: c_int = 32771;
pub const CMARK_NODE_ITEM: c_int = 32772;
pub const CMARK_NODE_CODE_BLOCK: c_int = 32773;
pub const CMARK_NODE_HTML_BLOCK: c_int = 32774;
pub const CMARK_NODE_CUSTOM_BLOCK: c_int = 32775;
pub const CMARK_NODE_PARAGRAPH: c_int = 32776;
pub const CMARK_NODE_HEADING: c_int = 32777;
pub const CMARK_NODE_THEMATIC_BREAK: c_int = 32778;
pub const CMARK_NODE_FOOTNOTE_DEFINITION: c_int = 32779;
pub const CMARK_NODE_TEXT: c_int = 49153;
pub const CMARK_NODE_SOFTBREAK: c_int = 49154;
pub const CMARK_NODE_LINEBREAK: c_int = 49155;
pub const CMARK_NODE_CODE: c_int = 49156;
pub const CMARK_NODE_HTML_INLINE: c_int = 49157;
pub const CMARK_NODE_CUSTOM_INLINE: c_int = 49158;
pub const CMARK_NODE_EMPH: c_int = 49159;
pub const CMARK_NODE_STRONG: c_int = 49160;
pub const CMARK_NODE_LINK: c_int = 49161;
pub const CMARK_NODE_IMAGE: c_int = 49162;
pub const CMARK_NODE_FOOTNOTE_REFERENCE: c_int = 49163;
pub const cmark_node_type = c_uint;
pub extern var CMARK_NODE_LAST_BLOCK: cmark_node_type;
pub extern var CMARK_NODE_LAST_INLINE: cmark_node_type;
pub const CMARK_NO_LIST: c_int = 0;
pub const CMARK_BULLET_LIST: c_int = 1;
pub const CMARK_ORDERED_LIST: c_int = 2;
pub const cmark_list_type = c_uint;
pub const CMARK_NO_DELIM: c_int = 0;
pub const CMARK_PERIOD_DELIM: c_int = 1;
pub const CMARK_PAREN_DELIM: c_int = 2;
pub const cmark_delim_type = c_uint;
pub const struct_cmark_node = opaque {
    pub const cmark_node_free = __root.cmark_node_free;
    pub const cmark_node_next = __root.cmark_node_next;
    pub const cmark_node_previous = __root.cmark_node_previous;
    pub const cmark_node_parent = __root.cmark_node_parent;
    pub const cmark_node_first_child = __root.cmark_node_first_child;
    pub const cmark_node_last_child = __root.cmark_node_last_child;
    pub const cmark_node_parent_footnote_def = __root.cmark_node_parent_footnote_def;
    pub const cmark_iter_new = __root.cmark_iter_new;
    pub const cmark_node_get_user_data = __root.cmark_node_get_user_data;
    pub const cmark_node_set_user_data = __root.cmark_node_set_user_data;
    pub const cmark_node_set_user_data_free_func = __root.cmark_node_set_user_data_free_func;
    pub const cmark_node_get_type = __root.cmark_node_get_type;
    pub const cmark_node_get_type_string = __root.cmark_node_get_type_string;
    pub const cmark_node_get_literal = __root.cmark_node_get_literal;
    pub const cmark_node_set_literal = __root.cmark_node_set_literal;
    pub const cmark_node_get_heading_level = __root.cmark_node_get_heading_level;
    pub const cmark_node_set_heading_level = __root.cmark_node_set_heading_level;
    pub const cmark_node_get_list_type = __root.cmark_node_get_list_type;
    pub const cmark_node_set_list_type = __root.cmark_node_set_list_type;
    pub const cmark_node_get_list_delim = __root.cmark_node_get_list_delim;
    pub const cmark_node_set_list_delim = __root.cmark_node_set_list_delim;
    pub const cmark_node_get_list_start = __root.cmark_node_get_list_start;
    pub const cmark_node_set_list_start = __root.cmark_node_set_list_start;
    pub const cmark_node_get_list_tight = __root.cmark_node_get_list_tight;
    pub const cmark_node_set_list_tight = __root.cmark_node_set_list_tight;
    pub const cmark_node_get_item_index = __root.cmark_node_get_item_index;
    pub const cmark_node_set_item_index = __root.cmark_node_set_item_index;
    pub const cmark_node_get_fence_info = __root.cmark_node_get_fence_info;
    pub const cmark_node_set_fence_info = __root.cmark_node_set_fence_info;
    pub const cmark_node_set_fenced = __root.cmark_node_set_fenced;
    pub const cmark_node_get_fenced = __root.cmark_node_get_fenced;
    pub const cmark_node_get_url = __root.cmark_node_get_url;
    pub const cmark_node_set_url = __root.cmark_node_set_url;
    pub const cmark_node_get_title = __root.cmark_node_get_title;
    pub const cmark_node_set_title = __root.cmark_node_set_title;
    pub const cmark_node_get_on_enter = __root.cmark_node_get_on_enter;
    pub const cmark_node_set_on_enter = __root.cmark_node_set_on_enter;
    pub const cmark_node_get_on_exit = __root.cmark_node_get_on_exit;
    pub const cmark_node_set_on_exit = __root.cmark_node_set_on_exit;
    pub const cmark_node_get_start_line = __root.cmark_node_get_start_line;
    pub const cmark_node_get_start_column = __root.cmark_node_get_start_column;
    pub const cmark_node_get_end_line = __root.cmark_node_get_end_line;
    pub const cmark_node_get_end_column = __root.cmark_node_get_end_column;
    pub const cmark_node_unlink = __root.cmark_node_unlink;
    pub const cmark_node_insert_before = __root.cmark_node_insert_before;
    pub const cmark_node_insert_after = __root.cmark_node_insert_after;
    pub const cmark_node_replace = __root.cmark_node_replace;
    pub const cmark_node_prepend_child = __root.cmark_node_prepend_child;
    pub const cmark_node_append_child = __root.cmark_node_append_child;
    pub const cmark_consolidate_text_nodes = __root.cmark_consolidate_text_nodes;
    pub const cmark_node_own = __root.cmark_node_own;
    pub const cmark_render_xml = __root.cmark_render_xml;
    pub const cmark_render_xml_with_mem = __root.cmark_render_xml_with_mem;
    pub const cmark_render_html = __root.cmark_render_html;
    pub const cmark_render_html_with_mem = __root.cmark_render_html_with_mem;
    pub const cmark_render_man = __root.cmark_render_man;
    pub const cmark_render_man_with_mem = __root.cmark_render_man_with_mem;
    pub const cmark_render_commonmark = __root.cmark_render_commonmark;
    pub const cmark_render_commonmark_with_mem = __root.cmark_render_commonmark_with_mem;
    pub const cmark_render_plaintext = __root.cmark_render_plaintext;
    pub const cmark_render_plaintext_with_mem = __root.cmark_render_plaintext_with_mem;
    pub const cmark_render_latex = __root.cmark_render_latex;
    pub const cmark_render_latex_with_mem = __root.cmark_render_latex_with_mem;
    pub const cmark_node_set_type = __root.cmark_node_set_type;
    pub const cmark_node_get_string_content = __root.cmark_node_get_string_content;
    pub const cmark_node_set_string_content = __root.cmark_node_set_string_content;
    pub const cmark_node_get_syntax_extension = __root.cmark_node_get_syntax_extension;
    pub const cmark_node_set_syntax_extension = __root.cmark_node_set_syntax_extension;
    pub const cmark_node_unput = __root.cmark_node_unput;
    pub const cmark_gfm_extensions_get_table_columns = __root.cmark_gfm_extensions_get_table_columns;
    pub const cmark_gfm_extensions_set_table_columns = __root.cmark_gfm_extensions_set_table_columns;
    pub const cmark_gfm_extensions_get_table_alignments = __root.cmark_gfm_extensions_get_table_alignments;
    pub const cmark_gfm_extensions_set_table_alignments = __root.cmark_gfm_extensions_set_table_alignments;
    pub const cmark_gfm_extensions_get_table_row_is_header = __root.cmark_gfm_extensions_get_table_row_is_header;
    pub const cmark_gfm_extensions_set_table_row_is_header = __root.cmark_gfm_extensions_set_table_row_is_header;
    pub const cmark_gfm_extensions_get_tasklist_item_checked = __root.cmark_gfm_extensions_get_tasklist_item_checked;
    pub const cmark_gfm_extensions_set_tasklist_item_checked = __root.cmark_gfm_extensions_set_tasklist_item_checked;
    pub const free = __root.cmark_node_free;
    pub const next = __root.cmark_node_next;
    pub const previous = __root.cmark_node_previous;
    pub const parent = __root.cmark_node_parent;
    pub const first_child = __root.cmark_node_first_child;
    pub const last_child = __root.cmark_node_last_child;
    pub const parent_footnote_def = __root.cmark_node_parent_footnote_def;
    pub const new = __root.cmark_iter_new;
    pub const get_user_data = __root.cmark_node_get_user_data;
    pub const set_user_data = __root.cmark_node_set_user_data;
    pub const set_user_data_free_func = __root.cmark_node_set_user_data_free_func;
    pub const get_type = __root.cmark_node_get_type;
    pub const get_type_string = __root.cmark_node_get_type_string;
    pub const get_literal = __root.cmark_node_get_literal;
    pub const set_literal = __root.cmark_node_set_literal;
    pub const get_heading_level = __root.cmark_node_get_heading_level;
    pub const set_heading_level = __root.cmark_node_set_heading_level;
    pub const get_list_type = __root.cmark_node_get_list_type;
    pub const set_list_type = __root.cmark_node_set_list_type;
    pub const get_list_delim = __root.cmark_node_get_list_delim;
    pub const set_list_delim = __root.cmark_node_set_list_delim;
    pub const get_list_start = __root.cmark_node_get_list_start;
    pub const set_list_start = __root.cmark_node_set_list_start;
    pub const get_list_tight = __root.cmark_node_get_list_tight;
    pub const set_list_tight = __root.cmark_node_set_list_tight;
    pub const get_item_index = __root.cmark_node_get_item_index;
    pub const set_item_index = __root.cmark_node_set_item_index;
    pub const get_fence_info = __root.cmark_node_get_fence_info;
    pub const set_fence_info = __root.cmark_node_set_fence_info;
    pub const set_fenced = __root.cmark_node_set_fenced;
    pub const get_fenced = __root.cmark_node_get_fenced;
    pub const get_url = __root.cmark_node_get_url;
    pub const set_url = __root.cmark_node_set_url;
    pub const get_title = __root.cmark_node_get_title;
    pub const set_title = __root.cmark_node_set_title;
    pub const get_on_enter = __root.cmark_node_get_on_enter;
    pub const set_on_enter = __root.cmark_node_set_on_enter;
    pub const get_on_exit = __root.cmark_node_get_on_exit;
    pub const set_on_exit = __root.cmark_node_set_on_exit;
    pub const get_start_line = __root.cmark_node_get_start_line;
    pub const get_start_column = __root.cmark_node_get_start_column;
    pub const get_end_line = __root.cmark_node_get_end_line;
    pub const get_end_column = __root.cmark_node_get_end_column;
    pub const unlink = __root.cmark_node_unlink;
    pub const insert_before = __root.cmark_node_insert_before;
    pub const insert_after = __root.cmark_node_insert_after;
    pub const replace = __root.cmark_node_replace;
    pub const prepend_child = __root.cmark_node_prepend_child;
    pub const append_child = __root.cmark_node_append_child;
    pub const nodes = __root.cmark_consolidate_text_nodes;
    pub const own = __root.cmark_node_own;
    pub const xml = __root.cmark_render_xml;
    pub const mem = __root.cmark_render_xml_with_mem;
    pub const html = __root.cmark_render_html;
    pub const man = __root.cmark_render_man;
    pub const commonmark = __root.cmark_render_commonmark;
    pub const plaintext = __root.cmark_render_plaintext;
    pub const latex = __root.cmark_render_latex;
    pub const set_type = __root.cmark_node_set_type;
    pub const get_string_content = __root.cmark_node_get_string_content;
    pub const set_string_content = __root.cmark_node_set_string_content;
    pub const get_syntax_extension = __root.cmark_node_get_syntax_extension;
    pub const set_syntax_extension = __root.cmark_node_set_syntax_extension;
    pub const unput = __root.cmark_node_unput;
    pub const columns = __root.cmark_gfm_extensions_get_table_columns;
    pub const alignments = __root.cmark_gfm_extensions_get_table_alignments;
    pub const header = __root.cmark_gfm_extensions_get_table_row_is_header;
    pub const checked = __root.cmark_gfm_extensions_get_tasklist_item_checked;
};
pub const cmark_node = struct_cmark_node;
pub const struct_cmark_parser = opaque {
    pub const cmark_parser_free = __root.cmark_parser_free;
    pub const cmark_parser_feed = __root.cmark_parser_feed;
    pub const cmark_parser_finish = __root.cmark_parser_finish;
    pub const cmark_parser_set_backslash_ispunct_func = __root.cmark_parser_set_backslash_ispunct_func;
    pub const cmark_parser_get_line_number = __root.cmark_parser_get_line_number;
    pub const cmark_parser_get_offset = __root.cmark_parser_get_offset;
    pub const cmark_parser_get_column = __root.cmark_parser_get_column;
    pub const cmark_parser_get_first_nonspace = __root.cmark_parser_get_first_nonspace;
    pub const cmark_parser_get_first_nonspace_column = __root.cmark_parser_get_first_nonspace_column;
    pub const cmark_parser_get_indent = __root.cmark_parser_get_indent;
    pub const cmark_parser_is_blank = __root.cmark_parser_is_blank;
    pub const cmark_parser_has_partially_consumed_tab = __root.cmark_parser_has_partially_consumed_tab;
    pub const cmark_parser_get_last_line_length = __root.cmark_parser_get_last_line_length;
    pub const cmark_parser_add_child = __root.cmark_parser_add_child;
    pub const cmark_parser_advance_offset = __root.cmark_parser_advance_offset;
    pub const cmark_parser_feed_reentrant = __root.cmark_parser_feed_reentrant;
    pub const cmark_parser_attach_syntax_extension = __root.cmark_parser_attach_syntax_extension;
    pub const cmark_manage_extensions_special_characters = __root.cmark_manage_extensions_special_characters;
    pub const cmark_parser_get_syntax_extensions = __root.cmark_parser_get_syntax_extensions;
    pub const free = __root.cmark_parser_free;
    pub const feed = __root.cmark_parser_feed;
    pub const finish = __root.cmark_parser_finish;
    pub const set_backslash_ispunct_func = __root.cmark_parser_set_backslash_ispunct_func;
    pub const get_line_number = __root.cmark_parser_get_line_number;
    pub const get_offset = __root.cmark_parser_get_offset;
    pub const get_column = __root.cmark_parser_get_column;
    pub const get_first_nonspace = __root.cmark_parser_get_first_nonspace;
    pub const get_first_nonspace_column = __root.cmark_parser_get_first_nonspace_column;
    pub const get_indent = __root.cmark_parser_get_indent;
    pub const is_blank = __root.cmark_parser_is_blank;
    pub const has_partially_consumed_tab = __root.cmark_parser_has_partially_consumed_tab;
    pub const get_last_line_length = __root.cmark_parser_get_last_line_length;
    pub const add_child = __root.cmark_parser_add_child;
    pub const advance_offset = __root.cmark_parser_advance_offset;
    pub const feed_reentrant = __root.cmark_parser_feed_reentrant;
    pub const attach_syntax_extension = __root.cmark_parser_attach_syntax_extension;
    pub const characters = __root.cmark_manage_extensions_special_characters;
    pub const get_syntax_extensions = __root.cmark_parser_get_syntax_extensions;
};
pub const cmark_parser = struct_cmark_parser;
pub const struct_cmark_iter = opaque {
    pub const cmark_iter_free = __root.cmark_iter_free;
    pub const cmark_iter_next = __root.cmark_iter_next;
    pub const cmark_iter_get_node = __root.cmark_iter_get_node;
    pub const cmark_iter_get_event_type = __root.cmark_iter_get_event_type;
    pub const cmark_iter_get_root = __root.cmark_iter_get_root;
    pub const cmark_iter_reset = __root.cmark_iter_reset;
    pub const free = __root.cmark_iter_free;
    pub const next = __root.cmark_iter_next;
    pub const get_node = __root.cmark_iter_get_node;
    pub const get_event_type = __root.cmark_iter_get_event_type;
    pub const get_root = __root.cmark_iter_get_root;
    pub const reset = __root.cmark_iter_reset;
};
pub const cmark_iter = struct_cmark_iter;
pub const struct_cmark_syntax_extension = opaque {
    pub const cmark_syntax_extension_set_emphasis = __root.cmark_syntax_extension_set_emphasis;
    pub const cmark_syntax_extension_set_open_block_func = __root.cmark_syntax_extension_set_open_block_func;
    pub const cmark_syntax_extension_set_match_block_func = __root.cmark_syntax_extension_set_match_block_func;
    pub const cmark_syntax_extension_set_match_inline_func = __root.cmark_syntax_extension_set_match_inline_func;
    pub const cmark_syntax_extension_set_inline_from_delim_func = __root.cmark_syntax_extension_set_inline_from_delim_func;
    pub const cmark_syntax_extension_set_special_inline_chars = __root.cmark_syntax_extension_set_special_inline_chars;
    pub const cmark_syntax_extension_set_get_type_string_func = __root.cmark_syntax_extension_set_get_type_string_func;
    pub const cmark_syntax_extension_set_can_contain_func = __root.cmark_syntax_extension_set_can_contain_func;
    pub const cmark_syntax_extension_set_contains_inlines_func = __root.cmark_syntax_extension_set_contains_inlines_func;
    pub const cmark_syntax_extension_set_commonmark_render_func = __root.cmark_syntax_extension_set_commonmark_render_func;
    pub const cmark_syntax_extension_set_plaintext_render_func = __root.cmark_syntax_extension_set_plaintext_render_func;
    pub const cmark_syntax_extension_set_latex_render_func = __root.cmark_syntax_extension_set_latex_render_func;
    pub const cmark_syntax_extension_set_xml_attr_func = __root.cmark_syntax_extension_set_xml_attr_func;
    pub const cmark_syntax_extension_set_man_render_func = __root.cmark_syntax_extension_set_man_render_func;
    pub const cmark_syntax_extension_set_html_render_func = __root.cmark_syntax_extension_set_html_render_func;
    pub const cmark_syntax_extension_set_html_filter_func = __root.cmark_syntax_extension_set_html_filter_func;
    pub const cmark_syntax_extension_set_commonmark_escape_func = __root.cmark_syntax_extension_set_commonmark_escape_func;
    pub const cmark_syntax_extension_set_private = __root.cmark_syntax_extension_set_private;
    pub const cmark_syntax_extension_get_private = __root.cmark_syntax_extension_get_private;
    pub const cmark_syntax_extension_set_postprocess_func = __root.cmark_syntax_extension_set_postprocess_func;
    pub const cmark_syntax_extension_set_opaque_alloc_func = __root.cmark_syntax_extension_set_opaque_alloc_func;
    pub const cmark_syntax_extension_set_opaque_free_func = __root.cmark_syntax_extension_set_opaque_free_func;
    pub const set_emphasis = __root.cmark_syntax_extension_set_emphasis;
    pub const set_open_block_func = __root.cmark_syntax_extension_set_open_block_func;
    pub const set_match_block_func = __root.cmark_syntax_extension_set_match_block_func;
    pub const set_match_inline_func = __root.cmark_syntax_extension_set_match_inline_func;
    pub const set_inline_from_delim_func = __root.cmark_syntax_extension_set_inline_from_delim_func;
    pub const set_special_inline_chars = __root.cmark_syntax_extension_set_special_inline_chars;
    pub const set_get_type_string_func = __root.cmark_syntax_extension_set_get_type_string_func;
    pub const set_can_contain_func = __root.cmark_syntax_extension_set_can_contain_func;
    pub const set_contains_inlines_func = __root.cmark_syntax_extension_set_contains_inlines_func;
    pub const set_commonmark_render_func = __root.cmark_syntax_extension_set_commonmark_render_func;
    pub const set_plaintext_render_func = __root.cmark_syntax_extension_set_plaintext_render_func;
    pub const set_latex_render_func = __root.cmark_syntax_extension_set_latex_render_func;
    pub const set_xml_attr_func = __root.cmark_syntax_extension_set_xml_attr_func;
    pub const set_man_render_func = __root.cmark_syntax_extension_set_man_render_func;
    pub const set_html_render_func = __root.cmark_syntax_extension_set_html_render_func;
    pub const set_html_filter_func = __root.cmark_syntax_extension_set_html_filter_func;
    pub const set_commonmark_escape_func = __root.cmark_syntax_extension_set_commonmark_escape_func;
    pub const set_private = __root.cmark_syntax_extension_set_private;
    pub const get_private = __root.cmark_syntax_extension_get_private;
    pub const set_postprocess_func = __root.cmark_syntax_extension_set_postprocess_func;
    pub const set_opaque_alloc_func = __root.cmark_syntax_extension_set_opaque_alloc_func;
    pub const set_opaque_free_func = __root.cmark_syntax_extension_set_opaque_free_func;
};
pub const cmark_syntax_extension = struct_cmark_syntax_extension;
pub const struct_cmark_mem = extern struct {
    calloc: ?*const fn (usize, usize) callconv(.c) ?*anyopaque = null,
    realloc: ?*const fn (?*anyopaque, usize) callconv(.c) ?*anyopaque = null,
    free: ?*const fn (?*anyopaque) callconv(.c) void = null,
    pub const cmark_llist_append = __root.cmark_llist_append;
    pub const cmark_llist_free_full = __root.cmark_llist_free_full;
    pub const cmark_llist_free = __root.cmark_llist_free;
    pub const cmark_syntax_extension_free = __root.cmark_syntax_extension_free;
    pub const append = __root.cmark_llist_append;
    pub const full = __root.cmark_llist_free_full;
};
pub const cmark_mem = struct_cmark_mem;
pub extern fn cmark_get_default_mem_allocator() [*c]cmark_mem;
pub extern fn cmark_get_arena_mem_allocator() [*c]cmark_mem;
pub extern fn cmark_arena_reset() void;
pub const cmark_free_func = ?*const fn (mem: [*c]cmark_mem, user_data: ?*anyopaque) callconv(.c) void;
pub const struct__cmark_llist = extern struct {
    next: [*c]struct__cmark_llist = null,
    data: ?*anyopaque = null,
};
pub const cmark_llist = struct__cmark_llist;
pub extern fn cmark_llist_append(mem: [*c]cmark_mem, head: [*c]cmark_llist, data: ?*anyopaque) [*c]cmark_llist;
pub extern fn cmark_llist_free_full(mem: [*c]cmark_mem, head: [*c]cmark_llist, free_func: cmark_free_func) void;
pub extern fn cmark_llist_free(mem: [*c]cmark_mem, head: [*c]cmark_llist) void;
pub extern fn cmark_node_new(@"type": cmark_node_type) ?*cmark_node;
pub extern fn cmark_node_new_with_mem(@"type": cmark_node_type, mem: [*c]cmark_mem) ?*cmark_node;
pub extern fn cmark_node_new_with_ext(@"type": cmark_node_type, extension: ?*cmark_syntax_extension) ?*cmark_node;
pub extern fn cmark_node_new_with_mem_and_ext(@"type": cmark_node_type, mem: [*c]cmark_mem, extension: ?*cmark_syntax_extension) ?*cmark_node;
pub extern fn cmark_node_free(node: ?*cmark_node) void;
pub extern fn cmark_node_next(node: ?*cmark_node) ?*cmark_node;
pub extern fn cmark_node_previous(node: ?*cmark_node) ?*cmark_node;
pub extern fn cmark_node_parent(node: ?*cmark_node) ?*cmark_node;
pub extern fn cmark_node_first_child(node: ?*cmark_node) ?*cmark_node;
pub extern fn cmark_node_last_child(node: ?*cmark_node) ?*cmark_node;
pub extern fn cmark_node_parent_footnote_def(node: ?*cmark_node) ?*cmark_node;
pub const CMARK_EVENT_NONE: c_int = 0;
pub const CMARK_EVENT_DONE: c_int = 1;
pub const CMARK_EVENT_ENTER: c_int = 2;
pub const CMARK_EVENT_EXIT: c_int = 3;
pub const cmark_event_type = c_uint;
pub extern fn cmark_iter_new(root: ?*cmark_node) ?*cmark_iter;
pub extern fn cmark_iter_free(iter: ?*cmark_iter) void;
pub extern fn cmark_iter_next(iter: ?*cmark_iter) cmark_event_type;
pub extern fn cmark_iter_get_node(iter: ?*cmark_iter) ?*cmark_node;
pub extern fn cmark_iter_get_event_type(iter: ?*cmark_iter) cmark_event_type;
pub extern fn cmark_iter_get_root(iter: ?*cmark_iter) ?*cmark_node;
pub extern fn cmark_iter_reset(iter: ?*cmark_iter, current: ?*cmark_node, event_type: cmark_event_type) void;
pub extern fn cmark_node_get_user_data(node: ?*cmark_node) ?*anyopaque;
pub extern fn cmark_node_set_user_data(node: ?*cmark_node, user_data: ?*anyopaque) c_int;
pub extern fn cmark_node_set_user_data_free_func(node: ?*cmark_node, free_func: cmark_free_func) c_int;
pub extern fn cmark_node_get_type(node: ?*cmark_node) cmark_node_type;
pub extern fn cmark_node_get_type_string(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_get_literal(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_literal(node: ?*cmark_node, content: [*c]const u8) c_int;
pub extern fn cmark_node_get_heading_level(node: ?*cmark_node) c_int;
pub extern fn cmark_node_set_heading_level(node: ?*cmark_node, level: c_int) c_int;
pub extern fn cmark_node_get_list_type(node: ?*cmark_node) cmark_list_type;
pub extern fn cmark_node_set_list_type(node: ?*cmark_node, @"type": cmark_list_type) c_int;
pub extern fn cmark_node_get_list_delim(node: ?*cmark_node) cmark_delim_type;
pub extern fn cmark_node_set_list_delim(node: ?*cmark_node, delim: cmark_delim_type) c_int;
pub extern fn cmark_node_get_list_start(node: ?*cmark_node) c_int;
pub extern fn cmark_node_set_list_start(node: ?*cmark_node, start: c_int) c_int;
pub extern fn cmark_node_get_list_tight(node: ?*cmark_node) c_int;
pub extern fn cmark_node_set_list_tight(node: ?*cmark_node, tight: c_int) c_int;
pub extern fn cmark_node_get_item_index(node: ?*cmark_node) c_int;
pub extern fn cmark_node_set_item_index(node: ?*cmark_node, idx: c_int) c_int;
pub extern fn cmark_node_get_fence_info(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_fence_info(node: ?*cmark_node, info: [*c]const u8) c_int;
pub extern fn cmark_node_set_fenced(node: ?*cmark_node, fenced: c_int, length: c_int, offset: c_int, character: u8) c_int;
pub extern fn cmark_node_get_fenced(node: ?*cmark_node, length: [*c]c_int, offset: [*c]c_int, character: [*c]u8) c_int;
pub extern fn cmark_node_get_url(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_url(node: ?*cmark_node, url: [*c]const u8) c_int;
pub extern fn cmark_node_get_title(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_title(node: ?*cmark_node, title: [*c]const u8) c_int;
pub extern fn cmark_node_get_on_enter(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_on_enter(node: ?*cmark_node, on_enter: [*c]const u8) c_int;
pub extern fn cmark_node_get_on_exit(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_on_exit(node: ?*cmark_node, on_exit: [*c]const u8) c_int;
pub extern fn cmark_node_get_start_line(node: ?*cmark_node) c_int;
pub extern fn cmark_node_get_start_column(node: ?*cmark_node) c_int;
pub extern fn cmark_node_get_end_line(node: ?*cmark_node) c_int;
pub extern fn cmark_node_get_end_column(node: ?*cmark_node) c_int;
pub extern fn cmark_node_unlink(node: ?*cmark_node) void;
pub extern fn cmark_node_insert_before(node: ?*cmark_node, sibling: ?*cmark_node) c_int;
pub extern fn cmark_node_insert_after(node: ?*cmark_node, sibling: ?*cmark_node) c_int;
pub extern fn cmark_node_replace(oldnode: ?*cmark_node, newnode: ?*cmark_node) c_int;
pub extern fn cmark_node_prepend_child(node: ?*cmark_node, child: ?*cmark_node) c_int;
pub extern fn cmark_node_append_child(node: ?*cmark_node, child: ?*cmark_node) c_int;
pub extern fn cmark_consolidate_text_nodes(root: ?*cmark_node) void;
pub extern fn cmark_node_own(root: ?*cmark_node) void;
pub extern fn cmark_parser_new(options: c_int) ?*cmark_parser;
pub extern fn cmark_parser_new_with_mem(options: c_int, mem: [*c]cmark_mem) ?*cmark_parser;
pub extern fn cmark_parser_free(parser: ?*cmark_parser) void;
pub extern fn cmark_parser_feed(parser: ?*cmark_parser, buffer: [*c]const u8, len: usize) void;
pub extern fn cmark_parser_finish(parser: ?*cmark_parser) ?*cmark_node;
pub extern fn cmark_parse_document(buffer: [*c]const u8, len: usize, options: c_int) ?*cmark_node;
pub extern fn cmark_parse_file(f: [*c]FILE, options: c_int) ?*cmark_node;
pub extern fn cmark_render_xml(root: ?*cmark_node, options: c_int) [*c]u8;
pub extern fn cmark_render_xml_with_mem(root: ?*cmark_node, options: c_int, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_render_html(root: ?*cmark_node, options: c_int, extensions: [*c]cmark_llist) [*c]u8;
pub extern fn cmark_render_html_with_mem(root: ?*cmark_node, options: c_int, extensions: [*c]cmark_llist, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_render_man(root: ?*cmark_node, options: c_int, width: c_int) [*c]u8;
pub extern fn cmark_render_man_with_mem(root: ?*cmark_node, options: c_int, width: c_int, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_render_commonmark(root: ?*cmark_node, options: c_int, width: c_int) [*c]u8;
pub extern fn cmark_render_commonmark_with_mem(root: ?*cmark_node, options: c_int, width: c_int, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_render_plaintext(root: ?*cmark_node, options: c_int, width: c_int) [*c]u8;
pub extern fn cmark_render_plaintext_with_mem(root: ?*cmark_node, options: c_int, width: c_int, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_render_latex(root: ?*cmark_node, options: c_int, width: c_int) [*c]u8;
pub extern fn cmark_render_latex_with_mem(root: ?*cmark_node, options: c_int, width: c_int, mem: [*c]cmark_mem) [*c]u8;
pub extern fn cmark_version() c_int;
pub extern fn cmark_version_string() [*c]const u8;
pub const bufsize_t = i32;
pub const struct_cmark_renderer = opaque {};
pub const struct_cmark_html_renderer = opaque {};
pub const struct_cmark_chunk = opaque {};
pub const struct_cmark_plugin = opaque {
    pub const cmark_plugin_register_syntax_extension = __root.cmark_plugin_register_syntax_extension;
    pub const register_syntax_extension = __root.cmark_plugin_register_syntax_extension;
};
pub const cmark_plugin = struct_cmark_plugin;
pub const struct_subject = opaque {
    pub const cmark_inline_parser_advance_offset = __root.cmark_inline_parser_advance_offset;
    pub const cmark_inline_parser_get_offset = __root.cmark_inline_parser_get_offset;
    pub const cmark_inline_parser_set_offset = __root.cmark_inline_parser_set_offset;
    pub const cmark_inline_parser_get_chunk = __root.cmark_inline_parser_get_chunk;
    pub const cmark_inline_parser_in_bracket = __root.cmark_inline_parser_in_bracket;
    pub const cmark_inline_parser_peek_char = __root.cmark_inline_parser_peek_char;
    pub const cmark_inline_parser_peek_at = __root.cmark_inline_parser_peek_at;
    pub const cmark_inline_parser_is_eof = __root.cmark_inline_parser_is_eof;
    pub const cmark_inline_parser_take_while = __root.cmark_inline_parser_take_while;
    pub const cmark_inline_parser_push_delimiter = __root.cmark_inline_parser_push_delimiter;
    pub const cmark_inline_parser_remove_delimiter = __root.cmark_inline_parser_remove_delimiter;
    pub const cmark_inline_parser_get_last_delimiter = __root.cmark_inline_parser_get_last_delimiter;
    pub const cmark_inline_parser_get_line = __root.cmark_inline_parser_get_line;
    pub const cmark_inline_parser_get_column = __root.cmark_inline_parser_get_column;
    pub const cmark_inline_parser_scan_delimiters = __root.cmark_inline_parser_scan_delimiters;
    pub const offset = __root.cmark_inline_parser_advance_offset;
    pub const chunk = __root.cmark_inline_parser_get_chunk;
    pub const bracket = __root.cmark_inline_parser_in_bracket;
    pub const char = __root.cmark_inline_parser_peek_char;
    pub const at = __root.cmark_inline_parser_peek_at;
    pub const eof = __root.cmark_inline_parser_is_eof;
    pub const @"while" = __root.cmark_inline_parser_take_while;
    pub const line = __root.cmark_inline_parser_get_line;
    pub const column = __root.cmark_inline_parser_get_column;
    pub const delimiters = __root.cmark_inline_parser_scan_delimiters;
};
pub const cmark_inline_parser = struct_subject;
pub const struct_delimiter = extern struct {
    previous: [*c]struct_delimiter = null,
    next: [*c]struct_delimiter = null,
    inl_text: ?*cmark_node = null,
    position: bufsize_t = 0,
    length: bufsize_t = 0,
    delim_char: u8 = 0,
    can_open: c_int = 0,
    can_close: c_int = 0,
};
pub const delimiter = struct_delimiter;
pub const cmark_plugin_init_func = ?*const fn (plugin: ?*cmark_plugin) callconv(.c) c_int;
pub extern fn cmark_plugin_register_syntax_extension(plugin: ?*cmark_plugin, extension: ?*cmark_syntax_extension) c_int;
pub extern fn cmark_find_syntax_extension(name: [*c]const u8) ?*cmark_syntax_extension;
pub const cmark_open_block_func = ?*const fn (extension: ?*cmark_syntax_extension, indented: c_int, parser: ?*cmark_parser, parent_container: ?*cmark_node, input: [*c]u8, len: c_int) callconv(.c) ?*cmark_node;
pub const cmark_match_inline_func = ?*const fn (extension: ?*cmark_syntax_extension, parser: ?*cmark_parser, parent: ?*cmark_node, character: u8, inline_parser: ?*cmark_inline_parser) callconv(.c) ?*cmark_node;
pub const cmark_inline_from_delim_func = ?*const fn (extension: ?*cmark_syntax_extension, parser: ?*cmark_parser, inline_parser: ?*cmark_inline_parser, opener: [*c]delimiter, closer: [*c]delimiter) callconv(.c) [*c]delimiter;
pub const cmark_match_block_func = ?*const fn (extension: ?*cmark_syntax_extension, parser: ?*cmark_parser, input: [*c]u8, len: c_int, container: ?*cmark_node) callconv(.c) c_int;
pub const cmark_get_type_string_func = ?*const fn (extension: ?*cmark_syntax_extension, node: ?*cmark_node) callconv(.c) [*c]const u8;
pub const cmark_can_contain_func = ?*const fn (extension: ?*cmark_syntax_extension, node: ?*cmark_node, child: cmark_node_type) callconv(.c) c_int;
pub const cmark_contains_inlines_func = ?*const fn (extension: ?*cmark_syntax_extension, node: ?*cmark_node) callconv(.c) c_int;
pub const cmark_common_render_func = ?*const fn (extension: ?*cmark_syntax_extension, renderer: ?*struct_cmark_renderer, node: ?*cmark_node, ev_type: cmark_event_type, options: c_int) callconv(.c) void;
pub const cmark_commonmark_escape_func = ?*const fn (extension: ?*cmark_syntax_extension, node: ?*cmark_node, c: c_int) callconv(.c) c_int;
pub const cmark_xml_attr_func = ?*const fn (extension: ?*cmark_syntax_extension, node: ?*cmark_node) callconv(.c) [*c]const u8;
pub const cmark_html_render_func = ?*const fn (extension: ?*cmark_syntax_extension, renderer: ?*struct_cmark_html_renderer, node: ?*cmark_node, ev_type: cmark_event_type, options: c_int) callconv(.c) void;
pub const cmark_html_filter_func = ?*const fn (extension: ?*cmark_syntax_extension, tag: [*c]const u8, tag_len: usize) callconv(.c) c_int;
pub const cmark_postprocess_func = ?*const fn (extension: ?*cmark_syntax_extension, parser: ?*cmark_parser, root: ?*cmark_node) callconv(.c) ?*cmark_node;
pub const cmark_ispunct_func = ?*const fn (c: u8) callconv(.c) c_int;
pub const cmark_opaque_alloc_func = ?*const fn (extension: ?*cmark_syntax_extension, mem: [*c]cmark_mem, node: ?*cmark_node) callconv(.c) void;
pub const cmark_opaque_free_func = ?*const fn (extension: ?*cmark_syntax_extension, mem: [*c]cmark_mem, node: ?*cmark_node) callconv(.c) void;
pub extern fn cmark_syntax_extension_free(mem: [*c]cmark_mem, extension: ?*cmark_syntax_extension) void;
pub extern fn cmark_syntax_extension_new(name: [*c]const u8) ?*cmark_syntax_extension;
pub extern fn cmark_syntax_extension_add_node(is_inline: c_int) cmark_node_type;
pub extern fn cmark_syntax_extension_set_emphasis(extension: ?*cmark_syntax_extension, emphasis: c_int) void;
pub extern fn cmark_syntax_extension_set_open_block_func(extension: ?*cmark_syntax_extension, func: cmark_open_block_func) void;
pub extern fn cmark_syntax_extension_set_match_block_func(extension: ?*cmark_syntax_extension, func: cmark_match_block_func) void;
pub extern fn cmark_syntax_extension_set_match_inline_func(extension: ?*cmark_syntax_extension, func: cmark_match_inline_func) void;
pub extern fn cmark_syntax_extension_set_inline_from_delim_func(extension: ?*cmark_syntax_extension, func: cmark_inline_from_delim_func) void;
pub extern fn cmark_syntax_extension_set_special_inline_chars(extension: ?*cmark_syntax_extension, special_chars: [*c]cmark_llist) void;
pub extern fn cmark_syntax_extension_set_get_type_string_func(extension: ?*cmark_syntax_extension, func: cmark_get_type_string_func) void;
pub extern fn cmark_syntax_extension_set_can_contain_func(extension: ?*cmark_syntax_extension, func: cmark_can_contain_func) void;
pub extern fn cmark_syntax_extension_set_contains_inlines_func(extension: ?*cmark_syntax_extension, func: cmark_contains_inlines_func) void;
pub extern fn cmark_syntax_extension_set_commonmark_render_func(extension: ?*cmark_syntax_extension, func: cmark_common_render_func) void;
pub extern fn cmark_syntax_extension_set_plaintext_render_func(extension: ?*cmark_syntax_extension, func: cmark_common_render_func) void;
pub extern fn cmark_syntax_extension_set_latex_render_func(extension: ?*cmark_syntax_extension, func: cmark_common_render_func) void;
pub extern fn cmark_syntax_extension_set_xml_attr_func(extension: ?*cmark_syntax_extension, func: cmark_xml_attr_func) void;
pub extern fn cmark_syntax_extension_set_man_render_func(extension: ?*cmark_syntax_extension, func: cmark_common_render_func) void;
pub extern fn cmark_syntax_extension_set_html_render_func(extension: ?*cmark_syntax_extension, func: cmark_html_render_func) void;
pub extern fn cmark_syntax_extension_set_html_filter_func(extension: ?*cmark_syntax_extension, func: cmark_html_filter_func) void;
pub extern fn cmark_syntax_extension_set_commonmark_escape_func(extension: ?*cmark_syntax_extension, func: cmark_commonmark_escape_func) void;
pub extern fn cmark_syntax_extension_set_private(extension: ?*cmark_syntax_extension, priv: ?*anyopaque, free_func: cmark_free_func) void;
pub extern fn cmark_syntax_extension_get_private(extension: ?*cmark_syntax_extension) ?*anyopaque;
pub extern fn cmark_syntax_extension_set_postprocess_func(extension: ?*cmark_syntax_extension, func: cmark_postprocess_func) void;
pub extern fn cmark_syntax_extension_set_opaque_alloc_func(extension: ?*cmark_syntax_extension, func: cmark_opaque_alloc_func) void;
pub extern fn cmark_syntax_extension_set_opaque_free_func(extension: ?*cmark_syntax_extension, func: cmark_opaque_free_func) void;
pub extern fn cmark_parser_set_backslash_ispunct_func(parser: ?*cmark_parser, func: cmark_ispunct_func) void;
pub extern fn cmark_parser_get_line_number(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_offset(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_column(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_first_nonspace(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_first_nonspace_column(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_indent(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_is_blank(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_has_partially_consumed_tab(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_get_last_line_length(parser: ?*cmark_parser) c_int;
pub extern fn cmark_parser_add_child(parser: ?*cmark_parser, parent: ?*cmark_node, block_type: cmark_node_type, start_column: c_int) ?*cmark_node;
pub extern fn cmark_parser_advance_offset(parser: ?*cmark_parser, input: [*c]const u8, count: c_int, columns: c_int) void;
pub extern fn cmark_parser_feed_reentrant(parser: ?*cmark_parser, buffer: [*c]const u8, len: usize) void;
pub extern fn cmark_parser_attach_syntax_extension(parser: ?*cmark_parser, extension: ?*cmark_syntax_extension) c_int;
pub extern fn cmark_node_set_type(node: ?*cmark_node, @"type": cmark_node_type) c_int;
pub extern fn cmark_node_get_string_content(node: ?*cmark_node) [*c]const u8;
pub extern fn cmark_node_set_string_content(node: ?*cmark_node, content: [*c]const u8) c_int;
pub extern fn cmark_node_get_syntax_extension(node: ?*cmark_node) ?*cmark_syntax_extension;
pub extern fn cmark_node_set_syntax_extension(node: ?*cmark_node, extension: ?*cmark_syntax_extension) c_int;
pub const cmark_inline_predicate = ?*const fn (c: c_int) callconv(.c) c_int;
pub extern fn cmark_inline_parser_advance_offset(parser: ?*cmark_inline_parser) void;
pub extern fn cmark_inline_parser_get_offset(parser: ?*cmark_inline_parser) c_int;
pub extern fn cmark_inline_parser_set_offset(parser: ?*cmark_inline_parser, offset: c_int) void;
pub extern fn cmark_inline_parser_get_chunk(parser: ?*cmark_inline_parser) ?*struct_cmark_chunk;
pub extern fn cmark_inline_parser_in_bracket(parser: ?*cmark_inline_parser, image: c_int) c_int;
pub extern fn cmark_node_unput(node: ?*cmark_node, n: c_int) void;
pub extern fn cmark_inline_parser_peek_char(parser: ?*cmark_inline_parser) u8;
pub extern fn cmark_inline_parser_peek_at(parser: ?*cmark_inline_parser, pos: c_int) u8;
pub extern fn cmark_inline_parser_is_eof(parser: ?*cmark_inline_parser) c_int;
pub extern fn cmark_inline_parser_take_while(parser: ?*cmark_inline_parser, pred: cmark_inline_predicate) [*c]u8;
pub extern fn cmark_inline_parser_push_delimiter(parser: ?*cmark_inline_parser, c: u8, can_open: c_int, can_close: c_int, inl_text: ?*cmark_node) void;
pub extern fn cmark_inline_parser_remove_delimiter(parser: ?*cmark_inline_parser, delim: [*c]delimiter) void;
pub extern fn cmark_inline_parser_get_last_delimiter(parser: ?*cmark_inline_parser) [*c]delimiter;
pub extern fn cmark_inline_parser_get_line(parser: ?*cmark_inline_parser) c_int;
pub extern fn cmark_inline_parser_get_column(parser: ?*cmark_inline_parser) c_int;
pub extern fn cmark_inline_parser_scan_delimiters(parser: ?*cmark_inline_parser, max_delims: c_int, c: u8, left_flanking: [*c]c_int, right_flanking: [*c]c_int, punct_before: [*c]c_int, punct_after: [*c]c_int) c_int;
pub extern fn cmark_manage_extensions_special_characters(parser: ?*cmark_parser, add: c_int) void;
pub extern fn cmark_parser_get_syntax_extensions(parser: ?*cmark_parser) [*c]cmark_llist;
pub extern fn cmark_arena_push() void;
pub extern fn cmark_arena_pop() c_int;
pub extern fn cmark_gfm_core_extensions_ensure_registered() void;
pub extern fn cmark_gfm_extensions_get_table_columns(node: ?*cmark_node) u16;
pub extern fn cmark_gfm_extensions_set_table_columns(node: ?*cmark_node, n_columns: u16) c_int;
pub extern fn cmark_gfm_extensions_get_table_alignments(node: ?*cmark_node) [*c]u8;
pub extern fn cmark_gfm_extensions_set_table_alignments(node: ?*cmark_node, ncols: u16, alignments: [*c]u8) c_int;
pub extern fn cmark_gfm_extensions_get_table_row_is_header(node: ?*cmark_node) c_int;
pub extern fn cmark_gfm_extensions_set_table_row_is_header(node: ?*cmark_node, is_header: c_int) c_int;
pub extern fn cmark_gfm_extensions_get_tasklist_item_checked(node: ?*cmark_node) bool;
pub extern fn cmark_gfm_extensions_set_tasklist_item_checked(node: ?*cmark_node, is_checked: bool) c_int;
pub extern var CMARK_NODE_TABLE: cmark_node_type;
pub extern var CMARK_NODE_TABLE_ROW: cmark_node_type;
pub extern var CMARK_NODE_TABLE_CELL: cmark_node_type;
pub extern fn create_table_extension() ?*cmark_syntax_extension;
pub extern var CMARK_NODE_STRIKETHROUGH: cmark_node_type;
pub extern fn create_strikethrough_extension() ?*cmark_syntax_extension;

pub const __VERSION__ = "Aro aro-zig";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __AES__ = @as(c_int, 1);
pub const __VAES__ = @as(c_int, 1);
pub const __PCLMUL__ = @as(c_int, 1);
pub const __VPCLMULQDQ__ = @as(c_int, 1);
pub const __LZCNT__ = @as(c_int, 1);
pub const __RDRND__ = @as(c_int, 1);
pub const __FSGSBASE__ = @as(c_int, 1);
pub const __BMI__ = @as(c_int, 1);
pub const __BMI2__ = @as(c_int, 1);
pub const __POPCNT__ = @as(c_int, 1);
pub const __RTM__ = @as(c_int, 1);
pub const __PRFCHW__ = @as(c_int, 1);
pub const __RDSEED__ = @as(c_int, 1);
pub const __ADX__ = @as(c_int, 1);
pub const __MOVBE__ = @as(c_int, 1);
pub const __FMA__ = @as(c_int, 1);
pub const __F16C__ = @as(c_int, 1);
pub const __GFNI__ = @as(c_int, 1);
pub const __AVX512CD__ = @as(c_int, 1);
pub const __AVX512VPOPCNTDQ__ = @as(c_int, 1);
pub const __AVX512VNNI__ = @as(c_int, 1);
pub const __AVX512BF16__ = @as(c_int, 1);
pub const __AVX512FP16__ = @as(c_int, 1);
pub const __AVX512DQ__ = @as(c_int, 1);
pub const __AVX512BITALG__ = @as(c_int, 1);
pub const __AVX512BW__ = @as(c_int, 1);
pub const __AVX512VL__ = @as(c_int, 1);
pub const __EVEX256__ = @as(c_int, 1);
pub const __AVX512VBMI__ = @as(c_int, 1);
pub const __AVX512VBMI2__ = @as(c_int, 1);
pub const __AVX512IFMA__ = @as(c_int, 1);
pub const __SHA__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __XSAVE__ = @as(c_int, 1);
pub const __XSAVEOPT__ = @as(c_int, 1);
pub const __XSAVEC__ = @as(c_int, 1);
pub const __XSAVES__ = @as(c_int, 1);
pub const __CLFLUSHOPT__ = @as(c_int, 1);
pub const __CLWB__ = @as(c_int, 1);
pub const __WBNOINVD__ = @as(c_int, 1);
pub const __RDPID__ = @as(c_int, 1);
pub const __CLDEMOTE__ = @as(c_int, 1);
pub const __MOVDIRI__ = @as(c_int, 1);
pub const __MOVDIR64B__ = @as(c_int, 1);
pub const __INVPCID__ = @as(c_int, 1);
pub const __AMX_TILE__ = @as(c_int, 1);
pub const __AMX_INT8__ = @as(c_int, 1);
pub const __AMX_BF16__ = @as(c_int, 1);
pub const __AVXVNNI__ = @as(c_int, 1);
pub const __SERIALIZE__ = @as(c_int, 1);
pub const __TSXLDTRK__ = @as(c_int, 1);
pub const __CRC32__ = @as(c_int, 1);
pub const __AVX512F__ = @as(c_int, 1);
pub const __AVX2__ = @as(c_int, 1);
pub const __AVX__ = @as(c_int, 1);
pub const __SSE4_2__ = @as(c_int, 1);
pub const __SSE4_1__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:176:9
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:179:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:205:9
pub const __INT64_C = __helpers.L_SUFFIX;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:230:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:239:9
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const __pic__ = @as(c_int, 2);
pub const __PIC__ = @as(c_int, 2);
pub const __GLIBC_MINOR__ = @as(c_int, 39);
pub const CMARK_GFM_H = "";
pub const _STDIO_H = @as(c_int, 1);
pub const _FEATURES_H = @as(c_int, 1);
pub const __KERNEL_STRICT_NAMES = "";
pub inline fn __GNUC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub inline fn __glibc_clang_prereq(maj: anytype, min: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &maj;
    _ = &min;
    return @as(c_int, 0);
}
pub const __GLIBC_USE = @compileError("unable to translate macro: undefined identifier `__GLIBC_USE_`");
// /usr/include/features.h:188:9
pub const _DEFAULT_SOURCE = @as(c_int, 1);
pub const __GLIBC_USE_ISOC2X = @as(c_int, 0);
pub const __USE_ISOC11 = @as(c_int, 1);
pub const __USE_POSIX_IMPLICITLY = @as(c_int, 1);
pub const _POSIX_SOURCE = @as(c_int, 1);
pub const _POSIX_C_SOURCE = @as(c_long, 200809);
pub const __USE_POSIX = @as(c_int, 1);
pub const __USE_POSIX2 = @as(c_int, 1);
pub const __USE_POSIX199309 = @as(c_int, 1);
pub const __USE_POSIX199506 = @as(c_int, 1);
pub const __USE_XOPEN2K = @as(c_int, 1);
pub const __USE_ISOC95 = @as(c_int, 1);
pub const __USE_ISOC99 = @as(c_int, 1);
pub const __USE_XOPEN2K8 = @as(c_int, 1);
pub const _ATFILE_SOURCE = @as(c_int, 1);
pub const __WORDSIZE = @as(c_int, 64);
pub const __WORDSIZE_TIME64_COMPAT32 = @as(c_int, 1);
pub const __SYSCALL_WORDSIZE = @as(c_int, 64);
pub const __TIMESIZE = __WORDSIZE;
pub const __USE_MISC = @as(c_int, 1);
pub const __USE_ATFILE = @as(c_int, 1);
pub const __USE_FORTIFY_LEVEL = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_GETS = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_SCANF = @as(c_int, 0);
pub const __GLIBC_USE_C2X_STRTOL = @as(c_int, 0);
pub const _STDC_PREDEF_H = @as(c_int, 1);
pub const __STDC_IEC_559__ = @as(c_int, 1);
pub const __STDC_IEC_60559_BFP__ = @as(c_long, 201404);
pub const __STDC_IEC_559_COMPLEX__ = @as(c_int, 1);
pub const __STDC_IEC_60559_COMPLEX__ = @as(c_long, 201404);
pub const __STDC_ISO_10646__ = @as(c_long, 201706);
pub const __GNU_LIBRARY__ = @as(c_int, 6);
pub const __GLIBC__ = @as(c_int, 2);
pub inline fn __GLIBC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub const _SYS_CDEFS_H = @as(c_int, 1);
pub const __glibc_has_attribute = @compileError("unable to translate macro: undefined identifier `__has_attribute`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:45:10
pub inline fn __glibc_has_builtin(name: anytype) @TypeOf(__builtin.has_builtin(name)) {
    _ = &name;
    return __builtin.has_builtin(name);
}
pub const __glibc_has_extension = @compileError("unable to translate macro: undefined identifier `__has_extension`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:55:10
pub const __LEAF = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:65:11
pub const __LEAF_ATTR = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:66:11
pub const __THROW = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:79:11
pub const __THROWNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:80:11
pub const __NTH = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:81:11
pub const __NTHNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:82:11
pub const __COLD = @compileError("unable to translate macro: undefined identifier `__cold__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:102:11
pub inline fn __P(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub inline fn __PMT(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub const __CONCAT = @compileError("unable to translate C expr: unexpected token '##'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:131:9
pub const __STRING = @compileError("unable to translate C expr: unexpected token ''");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:132:9
pub const __ptr_t = ?*anyopaque;
pub const __BEGIN_DECLS = "";
pub const __END_DECLS = "";
pub inline fn __bos(ptr: anytype) @TypeOf(__builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1))) {
    _ = &ptr;
    return __builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1));
}
pub inline fn __bos0(ptr: anytype) @TypeOf(__builtin.object_size(ptr, @as(c_int, 0))) {
    _ = &ptr;
    return __builtin.object_size(ptr, @as(c_int, 0));
}
pub inline fn __glibc_objsize0(__o: anytype) @TypeOf(__bos0(__o)) {
    _ = &__o;
    return __bos0(__o);
}
pub inline fn __glibc_objsize(__o: anytype) @TypeOf(__bos(__o)) {
    _ = &__o;
    return __bos(__o);
}
pub const __warnattr = @compileError("unable to translate macro: undefined identifier `__warning__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:212:10
pub const __errordecl = @compileError("unable to translate macro: undefined identifier `__error__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:213:10
pub const __flexarr = @compileError("unable to translate C expr: unexpected token '['");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:225:10
pub const __glibc_c99_flexarr_available = @as(c_int, 1);
pub const __REDIRECT = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:256:10
pub const __REDIRECT_NTH = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:263:11
pub const __REDIRECT_NTHNL = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:265:11
pub const __ASMNAME = @compileError("unable to translate macro: undefined identifier `__USER_LABEL_PREFIX__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:268:10
pub inline fn __ASMNAME2(prefix: anytype, cname: anytype) @TypeOf(__STRING(prefix) ++ cname) {
    _ = &prefix;
    _ = &cname;
    return __STRING(prefix) ++ cname;
}
pub const __REDIRECT_FORTIFY = __REDIRECT;
pub const __REDIRECT_FORTIFY_NTH = __REDIRECT_NTH;
pub const __attribute_malloc__ = @compileError("unable to translate macro: undefined identifier `__malloc__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:298:10
pub const __attribute_alloc_size__ = @compileError("unable to translate macro: undefined identifier `__alloc_size__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:306:10
pub const __attribute_alloc_align__ = @compileError("unable to translate macro: undefined identifier `__alloc_align__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:315:10
pub const __attribute_pure__ = @compileError("unable to translate macro: undefined identifier `__pure__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:325:10
pub const __attribute_const__ = @compileError("unable to translate C expr: unexpected token '__attribute__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:332:10
pub const __attribute_maybe_unused__ = @compileError("unable to translate macro: undefined identifier `__unused__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:338:10
pub const __attribute_used__ = @compileError("unable to translate macro: undefined identifier `__used__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:347:10
pub const __attribute_noinline__ = @compileError("unable to translate macro: undefined identifier `__noinline__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:348:10
pub const __attribute_deprecated__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:356:10
pub const __attribute_deprecated_msg__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:366:10
pub const __attribute_format_arg__ = @compileError("unable to translate macro: undefined identifier `__format_arg__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:379:10
pub const __attribute_format_strfmon__ = @compileError("unable to translate macro: undefined identifier `__format__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:389:10
pub const __attribute_nonnull__ = @compileError("unable to translate macro: undefined identifier `__nonnull__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:401:11
pub inline fn __nonnull(params: anytype) @TypeOf(__attribute_nonnull__(params)) {
    _ = &params;
    return __attribute_nonnull__(params);
}
pub const __returns_nonnull = @compileError("unable to translate macro: undefined identifier `__returns_nonnull__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:414:10
pub const __attribute_warn_unused_result__ = @compileError("unable to translate macro: undefined identifier `__warn_unused_result__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:423:10
pub const __wur = "";
pub const __always_inline = @compileError("unable to translate macro: undefined identifier `__always_inline__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:441:10
pub const __attribute_artificial__ = @compileError("unable to translate macro: undefined identifier `__artificial__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:450:10
pub const __extern_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:472:11
pub const __extern_always_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:473:11
pub const __fortify_function = __extern_always_inline ++ __attribute_artificial__;
pub const __va_arg_pack = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:484:10
pub const __va_arg_pack_len = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack_len`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:485:10
pub const __restrict_arr = @compileError("unable to translate C expr: unexpected token '__restrict'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:512:10
pub inline fn __glibc_unlikely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 0))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 0));
}
pub inline fn __glibc_likely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 1))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 1));
}
pub const __attribute_nonstring__ = "";
pub inline fn __attribute_copy__(arg: anytype) void {
    _ = &arg;
    return;
}
pub const __LDOUBLE_REDIRECTS_TO_FLOAT128_ABI = @as(c_int, 0);
pub inline fn __LDBL_REDIR1(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR(name: anytype, proto: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR1_NTH(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR_NTH(name: anytype, proto: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR2_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __LDBL_REDIR_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __REDIRECT_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT(name, proto, alias);
}
pub inline fn __REDIRECT_NTH_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT_NTH(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT_NTH(name, proto, alias);
}
pub const __glibc_macro_warning1 = @compileError("unable to translate macro: undefined identifier `_Pragma`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:653:10
pub const __glibc_macro_warning = @compileError("unable to translate macro: undefined identifier `GCC`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:654:10
pub const __HAVE_GENERIC_SELECTION = @as(c_int, 1);
pub inline fn __fortified_attr_access(a: anytype, o: anytype, s: anytype) void {
    _ = &a;
    _ = &o;
    _ = &s;
    return;
}
pub inline fn __attr_access(x: anytype) void {
    _ = &x;
    return;
}
pub inline fn __attr_access_none(argno: anytype) void {
    _ = &argno;
    return;
}
pub inline fn __attr_dealloc(dealloc: anytype, argno: anytype) void {
    _ = &dealloc;
    _ = &argno;
    return;
}
pub const __attr_dealloc_free = "";
pub const __attribute_returns_twice__ = @compileError("unable to translate macro: undefined identifier `__returns_twice__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:718:10
pub const __stub___compat_bdflush = "";
pub const __stub_chflags = "";
pub const __stub_fchflags = "";
pub const __stub_gtty = "";
pub const __stub_revoke = "";
pub const __stub_setlogin = "";
pub const __stub_sigreturn = "";
pub const __stub_stty = "";
pub const __need_size_t = "";
pub const __need_NULL = "";
pub const __STDC_VERSION_STDDEF_H__ = @as(c_long, 202311);
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const offsetof = @compileError("unable to translate macro: undefined identifier `__builtin_offsetof`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stddef.h:18:9
pub const __need___va_list = "";
pub const __STDC_VERSION_STDARG_H__ = @as(c_int, 0);
pub const va_start = @compileError("unable to translate macro: undefined identifier `__builtin_va_start`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stdarg.h:12:9
pub const va_end = @compileError("unable to translate macro: undefined identifier `__builtin_va_end`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stdarg.h:14:9
pub const va_arg = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stdarg.h:15:9
pub const __va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stdarg.h:18:9
pub const va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /opt/zig-x86_64-linux-0.17.1/lib/compiler/aro/include/stdarg.h:22:9
pub const __GNUC_VA_LIST = @as(c_int, 1);
pub const _BITS_TYPES_H = @as(c_int, 1);
pub const __S16_TYPE = c_short;
pub const __U16_TYPE = c_ushort;
pub const __S32_TYPE = c_int;
pub const __U32_TYPE = c_uint;
pub const __SLONGWORD_TYPE = c_long;
pub const __ULONGWORD_TYPE = c_ulong;
pub const __SQUAD_TYPE = c_long;
pub const __UQUAD_TYPE = c_ulong;
pub const __SWORD_TYPE = c_long;
pub const __UWORD_TYPE = c_ulong;
pub const __SLONG32_TYPE = c_int;
pub const __ULONG32_TYPE = c_uint;
pub const __S64_TYPE = c_long;
pub const __U64_TYPE = c_ulong;
pub const _BITS_TYPESIZES_H = @as(c_int, 1);
pub const __SYSCALL_SLONG_TYPE = __SLONGWORD_TYPE;
pub const __SYSCALL_ULONG_TYPE = __ULONGWORD_TYPE;
pub const __DEV_T_TYPE = __UQUAD_TYPE;
pub const __UID_T_TYPE = __U32_TYPE;
pub const __GID_T_TYPE = __U32_TYPE;
pub const __INO_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __INO64_T_TYPE = __UQUAD_TYPE;
pub const __MODE_T_TYPE = __U32_TYPE;
pub const __NLINK_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSWORD_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF64_T_TYPE = __SQUAD_TYPE;
pub const __PID_T_TYPE = __S32_TYPE;
pub const __RLIM_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __RLIM64_T_TYPE = __UQUAD_TYPE;
pub const __BLKCNT_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __BLKCNT64_T_TYPE = __SQUAD_TYPE;
pub const __FSBLKCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSBLKCNT64_T_TYPE = __UQUAD_TYPE;
pub const __FSFILCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSFILCNT64_T_TYPE = __UQUAD_TYPE;
pub const __ID_T_TYPE = __U32_TYPE;
pub const __CLOCK_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __TIME_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __USECONDS_T_TYPE = __U32_TYPE;
pub const __SUSECONDS_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __SUSECONDS64_T_TYPE = __SQUAD_TYPE;
pub const __DADDR_T_TYPE = __S32_TYPE;
pub const __KEY_T_TYPE = __S32_TYPE;
pub const __CLOCKID_T_TYPE = __S32_TYPE;
pub const __TIMER_T_TYPE = ?*anyopaque;
pub const __BLKSIZE_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __FSID_T_TYPE = @compileError("unable to translate macro: undefined identifier `__val`");
// /usr/include/x86_64-linux-gnu/bits/typesizes.h:73:9
pub const __SSIZE_T_TYPE = __SWORD_TYPE;
pub const __CPU_MASK_TYPE = __SYSCALL_ULONG_TYPE;
pub const __OFF_T_MATCHES_OFF64_T = @as(c_int, 1);
pub const __INO_T_MATCHES_INO64_T = @as(c_int, 1);
pub const __RLIM_T_MATCHES_RLIM64_T = @as(c_int, 1);
pub const __STATFS_MATCHES_STATFS64 = @as(c_int, 1);
pub const __KERNEL_OLD_TIMEVAL_MATCHES_TIMEVAL64 = @as(c_int, 1);
pub const __FD_SETSIZE = @as(c_int, 1024);
pub const _BITS_TIME64_H = @as(c_int, 1);
pub const __TIME64_T_TYPE = __TIME_T_TYPE;
pub const _____fpos_t_defined = @as(c_int, 1);
pub const ____mbstate_t_defined = @as(c_int, 1);
pub const _____fpos64_t_defined = @as(c_int, 1);
pub const ____FILE_defined = @as(c_int, 1);
pub const __FILE_defined = @as(c_int, 1);
pub const __struct_FILE_defined = @as(c_int, 1);
pub const __getc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h:102:9
pub const __putc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h:106:9
pub const _IO_EOF_SEEN = @as(c_int, 0x0010);
pub inline fn __feof_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0);
}
pub const _IO_ERR_SEEN = @as(c_int, 0x0020);
pub inline fn __ferror_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0);
}
pub const _IO_USER_LOCK = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const __cookie_io_functions_t_defined = @as(c_int, 1);
pub const _VA_LIST_DEFINED = "";
pub const __off_t_defined = "";
pub const __ssize_t_defined = "";
pub const _IOFBF = @as(c_int, 0);
pub const _IOLBF = @as(c_int, 1);
pub const _IONBF = @as(c_int, 2);
pub const BUFSIZ = @as(c_int, 8192);
pub const EOF = -@as(c_int, 1);
pub const SEEK_SET = @as(c_int, 0);
pub const SEEK_CUR = @as(c_int, 1);
pub const SEEK_END = @as(c_int, 2);
pub const P_tmpdir = "/tmp";
pub const L_tmpnam = @as(c_int, 20);
pub const TMP_MAX = __helpers.promoteIntLiteral(c_int, 238328, .decimal);
pub const _BITS_STDIO_LIM_H = @as(c_int, 1);
pub const FILENAME_MAX = @as(c_int, 4096);
pub const L_ctermid = @as(c_int, 9);
pub const FOPEN_MAX = @as(c_int, 16);
pub const __attr_dealloc_fclose = __attr_dealloc(fclose, @as(c_int, 1));
pub const _BITS_FLOATN_H = "";
pub const __HAVE_FLOAT128 = @as(c_int, 1);
pub const __HAVE_DISTINCT_FLOAT128 = @as(c_int, 1);
pub const __HAVE_FLOAT64X = @as(c_int, 1);
pub const __HAVE_FLOAT64X_LONG_DOUBLE = @as(c_int, 1);
pub const __f128 = @compileError("unable to translate macro: undefined identifier `f128`");
// /usr/include/x86_64-linux-gnu/bits/floatn.h:65:12
pub const __CFLOAT128 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn.h:77:12
pub const _BITS_FLOATN_COMMON_H = "";
pub const __HAVE_FLOAT16 = @as(c_int, 0);
pub const __HAVE_FLOAT32 = @as(c_int, 1);
pub const __HAVE_FLOAT64 = @as(c_int, 1);
pub const __HAVE_FLOAT32X = @as(c_int, 1);
pub const __HAVE_FLOAT128X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT16 = __HAVE_FLOAT16;
pub const __HAVE_DISTINCT_FLOAT32 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT32X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT128X = __HAVE_FLOAT128X;
pub const __HAVE_FLOAT128_UNLIKE_LDBL = (__HAVE_DISTINCT_FLOAT128 != 0) and (__LDBL_MANT_DIG__ != @as(c_int, 113));
pub const __HAVE_FLOATN_NOT_TYPEDEF = @as(c_int, 1);
pub const __f32 = @compileError("unable to translate macro: undefined identifier `f32`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:93:12
pub const __f64 = @compileError("unable to translate macro: undefined identifier `f64`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:105:12
pub const __f32x = @compileError("unable to translate macro: undefined identifier `f32x`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:113:12
pub const __f64x = @compileError("unable to translate macro: undefined identifier `f64x`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:125:12
pub const __CFLOAT32 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:151:12
pub const __CFLOAT64 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:163:12
pub const __CFLOAT32X = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:171:12
pub const __CFLOAT64X = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:183:12
pub const __CLANG_STDINT_H = "";
pub const _STDINT_H = @as(c_int, 1);
pub const __GLIBC_USE_LIB_EXT2 = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT_C2X = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT_C2X = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_TYPES_EXT = @as(c_int, 0);
pub const _BITS_WCHAR_H = @as(c_int, 1);
pub const __WCHAR_MAX = __WCHAR_MAX__;
pub const __WCHAR_MIN = -__WCHAR_MAX - @as(c_int, 1);
pub const _BITS_STDINT_INTN_H = @as(c_int, 1);
pub const _BITS_STDINT_UINTN_H = @as(c_int, 1);
pub const _BITS_STDINT_LEAST_H = @as(c_int, 1);
pub const __intptr_t_defined = "";
pub const INT8_MIN = -@as(c_int, 128);
pub const INT16_MIN = -@as(c_int, 32767) - @as(c_int, 1);
pub const INT32_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const INT64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT8_MAX = @as(c_int, 127);
pub const INT16_MAX = @as(c_int, 32767);
pub const INT32_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const INT64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT8_MAX = @as(c_int, 255);
pub const UINT16_MAX = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT32_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INT_LEAST8_MIN = -@as(c_int, 128);
pub const INT_LEAST16_MIN = -@as(c_int, 32767) - @as(c_int, 1);
pub const INT_LEAST32_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const INT_LEAST64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT_LEAST8_MAX = @as(c_int, 127);
pub const INT_LEAST16_MAX = @as(c_int, 32767);
pub const INT_LEAST32_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const INT_LEAST64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT_LEAST8_MAX = @as(c_int, 255);
pub const UINT_LEAST16_MAX = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST32_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INT_FAST8_MIN = -@as(c_int, 128);
pub const INT_FAST16_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INT_FAST32_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INT_FAST64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT_FAST8_MAX = @as(c_int, 127);
pub const INT_FAST16_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const INT_FAST32_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const INT_FAST64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT_FAST8_MAX = @as(c_int, 255);
pub const UINT_FAST16_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST32_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INTPTR_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INTPTR_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const UINTPTR_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const INTMAX_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INTMAX_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINTMAX_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const PTRDIFF_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const PTRDIFF_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const SIG_ATOMIC_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const SIG_ATOMIC_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const SIZE_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const WCHAR_MIN = __WCHAR_MIN;
pub const WCHAR_MAX = __WCHAR_MAX;
pub const WINT_MIN = @as(c_uint, 0);
pub const WINT_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub inline fn INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const INT64_C = __helpers.L_SUFFIX;
pub inline fn UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const UINT32_C = __helpers.U_SUFFIX;
pub const UINT64_C = __helpers.UL_SUFFIX;
pub const INTMAX_C = __helpers.L_SUFFIX;
pub const UINTMAX_C = __helpers.UL_SUFFIX;
pub const CMARK_GFM_EXPORT = "";
pub const CMARK_GFM_VERSION_H = "";
pub const CMARK_GFM_VERSION = (((@as(c_int, 0) << @as(c_int, 24)) | (@as(c_int, 29) << @as(c_int, 16))) | (@as(c_int, 0) << @as(c_int, 8))) | @as(c_int, 14);
pub const CMARK_GFM_VERSION_STRING = "0.29.0.gfm.14";
pub const CMARK_NODE_TYPE_PRESENT = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const CMARK_NODE_TYPE_BLOCK = CMARK_NODE_TYPE_PRESENT | @as(c_int, 0x0000);
pub const CMARK_NODE_TYPE_INLINE = CMARK_NODE_TYPE_PRESENT | @as(c_int, 0x4000);
pub const CMARK_NODE_TYPE_MASK = __helpers.promoteIntLiteral(c_int, 0xc000, .hex);
pub const CMARK_NODE_VALUE_MASK = @as(c_int, 0x3fff);
pub const CMARK_NODE_HEADER = CMARK_NODE_HEADING;
pub const CMARK_NODE_HRULE = CMARK_NODE_THEMATIC_BREAK;
pub const CMARK_NODE_HTML = CMARK_NODE_HTML_BLOCK;
pub const CMARK_NODE_INLINE_HTML = CMARK_NODE_HTML_INLINE;
pub const cmark_node_get_header_level = cmark_node_get_heading_level;
pub const cmark_node_set_header_level = cmark_node_set_heading_level;
pub const CMARK_OPT_DEFAULT = @as(c_int, 0);
pub const CMARK_OPT_SOURCEPOS = @as(c_int, 1) << @as(c_int, 1);
pub const CMARK_OPT_HARDBREAKS = @as(c_int, 1) << @as(c_int, 2);
pub const CMARK_OPT_SAFE = @as(c_int, 1) << @as(c_int, 3);
pub const CMARK_OPT_UNSAFE = @as(c_int, 1) << @as(c_int, 17);
pub const CMARK_OPT_NOBREAKS = @as(c_int, 1) << @as(c_int, 4);
pub const CMARK_OPT_NORMALIZE = @as(c_int, 1) << @as(c_int, 8);
pub const CMARK_OPT_VALIDATE_UTF8 = @as(c_int, 1) << @as(c_int, 9);
pub const CMARK_OPT_SMART = @as(c_int, 1) << @as(c_int, 10);
pub const CMARK_OPT_GITHUB_PRE_LANG = @as(c_int, 1) << @as(c_int, 11);
pub const CMARK_OPT_LIBERAL_HTML_TAG = @as(c_int, 1) << @as(c_int, 12);
pub const CMARK_OPT_FOOTNOTES = @as(c_int, 1) << @as(c_int, 13);
pub const CMARK_OPT_STRIKETHROUGH_DOUBLE_TILDE = @as(c_int, 1) << @as(c_int, 14);
pub const CMARK_OPT_TABLE_PREFER_STYLE_ATTRIBUTES = @as(c_int, 1) << @as(c_int, 15);
pub const CMARK_OPT_FULL_INFO_STRING = @as(c_int, 1) << @as(c_int, 16);
pub const NODE_DOCUMENT = CMARK_NODE_DOCUMENT;
pub const NODE_BLOCK_QUOTE = CMARK_NODE_BLOCK_QUOTE;
pub const NODE_LIST = CMARK_NODE_LIST;
pub const NODE_ITEM = CMARK_NODE_ITEM;
pub const NODE_CODE_BLOCK = CMARK_NODE_CODE_BLOCK;
pub const NODE_HTML_BLOCK = CMARK_NODE_HTML_BLOCK;
pub const NODE_CUSTOM_BLOCK = CMARK_NODE_CUSTOM_BLOCK;
pub const NODE_PARAGRAPH = CMARK_NODE_PARAGRAPH;
pub const NODE_HEADING = CMARK_NODE_HEADING;
pub const NODE_HEADER = CMARK_NODE_HEADER;
pub const NODE_THEMATIC_BREAK = CMARK_NODE_THEMATIC_BREAK;
pub const NODE_HRULE = CMARK_NODE_HRULE;
pub const NODE_TEXT = CMARK_NODE_TEXT;
pub const NODE_SOFTBREAK = CMARK_NODE_SOFTBREAK;
pub const NODE_LINEBREAK = CMARK_NODE_LINEBREAK;
pub const NODE_CODE = CMARK_NODE_CODE;
pub const NODE_HTML_INLINE = CMARK_NODE_HTML_INLINE;
pub const NODE_CUSTOM_INLINE = CMARK_NODE_CUSTOM_INLINE;
pub const NODE_EMPH = CMARK_NODE_EMPH;
pub const NODE_STRONG = CMARK_NODE_STRONG;
pub const NODE_LINK = CMARK_NODE_LINK;
pub const NODE_IMAGE = CMARK_NODE_IMAGE;
pub const BULLET_LIST = CMARK_BULLET_LIST;
pub const ORDERED_LIST = CMARK_ORDERED_LIST;
pub const PERIOD_DELIM = CMARK_PERIOD_DELIM;
pub const PAREN_DELIM = CMARK_PAREN_DELIM;
pub const CMARK_GFM_EXTENSION_API_H = "";
pub const CMARK_GFM_CORE_EXTENSIONS_H = "";
pub const @"bool" = bool;
pub const @"true" = @as(c_int, 1);
pub const @"false" = @as(c_int, 0);
pub const __bool_true_false_are_defined = @as(c_int, 1);
pub const cmark_gfm_extensions_tasklist_is_checked = cmark_gfm_extensions_get_tasklist_item_checked;
pub const CMARK_GFM_TABLE_H = "";
pub const CMARK_GFM_STRIKETHROUGH_H = "";
pub const _G_fpos_t = struct__G_fpos_t;
pub const _G_fpos64_t = struct__G_fpos64_t;
pub const _IO_marker = struct__IO_marker;
pub const _IO_codecvt = struct__IO_codecvt;
pub const _IO_wide_data = struct__IO_wide_data;
pub const _IO_FILE = struct__IO_FILE;
pub const _IO_cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const _cmark_llist = struct__cmark_llist;
pub const cmark_renderer = struct_cmark_renderer;
pub const cmark_html_renderer = struct_cmark_html_renderer;
pub const cmark_chunk = struct_cmark_chunk;
pub const subject = struct_subject;

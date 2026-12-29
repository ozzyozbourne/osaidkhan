//! The part of cmark-gfm which the generator uses, declared by hand from its headers.
pub const cmark_node = opaque {};
const Parser = opaque {};
const Extension = opaque {};

pub const CMARK_OPT_SMART: c_int = 1 << 10;
pub const CMARK_OPT_FOOTNOTES: c_int = 1 << 13;
pub const CMARK_OPT_UNSAFE: c_int = 1 << 17;

const block = 0x8000;
pub const CMARK_NODE_BLOCK_QUOTE: c_uint = block | 0x2;
pub const CMARK_NODE_LIST: c_uint = block | 0x3;
pub const CMARK_NODE_ITEM: c_uint = block | 0x4;
pub const CMARK_NODE_CODE_BLOCK: c_uint = block | 0x5;
pub const CMARK_NODE_HTML_BLOCK: c_uint = block | 0x6;
pub const CMARK_NODE_PARAGRAPH: c_uint = block | 0x8;
pub const CMARK_NODE_HEADING: c_uint = block | 0x9;
pub const CMARK_NODE_THEMATIC_BREAK: c_uint = block | 0xa;
pub const CMARK_NODE_FOOTNOTE_DEFINITION: c_uint = block | 0xb;

const inl = 0xc000;
pub const CMARK_NODE_TEXT: c_uint = inl | 0x1;
pub const CMARK_NODE_SOFTBREAK: c_uint = inl | 0x2;
pub const CMARK_NODE_LINEBREAK: c_uint = inl | 0x3;
pub const CMARK_NODE_CODE: c_uint = inl | 0x4;
pub const CMARK_NODE_HTML_INLINE: c_uint = inl | 0x5;
pub const CMARK_NODE_EMPH: c_uint = inl | 0x7;
pub const CMARK_NODE_STRONG: c_uint = inl | 0x8;
pub const CMARK_NODE_LINK: c_uint = inl | 0x9;
pub const CMARK_NODE_IMAGE: c_uint = inl | 0xa;
pub const CMARK_NODE_FOOTNOTE_REFERENCE: c_uint = inl | 0xb;

// Extensions get their numbers when they are registered.
pub extern var CMARK_NODE_TABLE: c_uint;
pub extern var CMARK_NODE_TABLE_ROW: c_uint;
pub extern var CMARK_NODE_TABLE_CELL: c_uint;
pub extern var CMARK_NODE_STRIKETHROUGH: c_uint;

pub const CMARK_ORDERED_LIST: c_uint = 2;

pub extern fn cmark_gfm_core_extensions_ensure_registered() void;
pub extern fn cmark_find_syntax_extension(name: [*:0]const u8) ?*Extension;
pub extern fn cmark_parser_new(options: c_int) ?*Parser;
pub extern fn cmark_parser_free(parser: *Parser) void;
pub extern fn cmark_parser_attach_syntax_extension(parser: *Parser, extension: ?*Extension) c_int;
pub extern fn cmark_parser_feed(parser: *Parser, buffer: [*]const u8, len: usize) void;
pub extern fn cmark_parser_finish(parser: *Parser) ?*cmark_node;

pub extern fn cmark_node_free(node: *cmark_node) void;
pub extern fn cmark_node_next(node: *cmark_node) ?*cmark_node;
pub extern fn cmark_node_parent(node: *cmark_node) ?*cmark_node;
pub extern fn cmark_node_first_child(node: *cmark_node) ?*cmark_node;
pub extern fn cmark_node_last_child(node: *cmark_node) ?*cmark_node;
pub extern fn cmark_node_parent_footnote_def(node: *cmark_node) ?*cmark_node;
pub extern fn cmark_node_get_type(node: *cmark_node) c_uint;
pub extern fn cmark_node_get_type_string(node: *cmark_node) ?[*:0]const u8;
pub extern fn cmark_node_get_literal(node: *cmark_node) ?[*:0]const u8;
pub extern fn cmark_node_get_url(node: *cmark_node) ?[*:0]const u8;
pub extern fn cmark_node_get_fence_info(node: *cmark_node) ?[*:0]const u8;
pub extern fn cmark_node_get_heading_level(node: *cmark_node) c_int;
pub extern fn cmark_node_get_list_type(node: *cmark_node) c_uint;
pub extern fn cmark_node_get_list_start(node: *cmark_node) c_int;
pub extern fn cmark_node_get_list_tight(node: *cmark_node) c_int;
pub extern fn cmark_node_get_start_line(node: *cmark_node) c_int;
pub extern fn cmark_gfm_extensions_get_table_row_is_header(node: *cmark_node) c_int;

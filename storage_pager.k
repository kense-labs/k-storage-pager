namespace storage_pager;

import std;
import os;

struct Page { id: i64 = -1, bytes: u8[4096] = [0; 4096], dirty: bool = false }
inline fn pin_page(data: const u8[:], id: i64, p: Page&) -> bool {
    if p.id >= 0 || data.len % 4096 != 0 || id < 0 || id >= data.len / 4096 { return false; }
    let off = id << 12; let src = data[off..off + 4096];
    for j in 4096 { p.bytes[j] = src[j]; } p.id = id; p.dirty = false; return true;
}
inline fn edit(p: Page&, pos: i64, value: u8) -> bool {
    if p.id < 0 || pos < 0 || pos >= 4096 { return false; }
    p.bytes[pos] = value; p.dirty = true; return true;
}
fn release(path: const u8[:], p: Page&) -> bool {
    if p.id < 0 { return false; }
    if p.dirty { var data: u8[>..] = [];
        if !read_file(path, data) || (data.len & 4095) != 0 || p.id >= (data.len >> 12) { return false; }
        let off = p.id << 12; let dst = data[off..off + 4096];
        for i in 4096 { dst[i] = p.bytes[i]; }
        if !write_file_atomic(path, data) { return false; } }
    p = Page { .. }; return true;
}

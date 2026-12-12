import std;
import storage_pager from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 12 { var data: u8[16384] = [0; 16384]; for j in 4 { data[j * 4096] = j as u8; }
        var p = storage_pager::Page { .. }; let id = i % 6 - 1; let ok = storage_pager::pin_page(data[..16384 - i / 6], id, p);
        law(i, i > 0 && i < 5, ok, if ok { p.bytes[0] == id && p.id == id && !p.dirty } else { p.id == -1 }); }
}

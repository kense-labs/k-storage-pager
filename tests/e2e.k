import std;
import storage_pager from "..";
import os;

fn main() {
    let path = str("test-", random_seed());

    let data: u8[8192] = [0; 8192]; assert(write_file(path, data)); var p = storage_pager::Page { .. };
    assert(storage_pager::pin_page(data, 1, p) && !storage_pager::pin_page(data, 0, p) && storage_pager::edit(p, 4095, 90));
    assert(storage_pager::release(path, p) && !storage_pager::release(path, p));
    var b: u8[>..] = []; assert(read_file(path, b) && delete_file(path) && b[8191] == 90 && b[4095] == 0);
    print("E2E OK");
}

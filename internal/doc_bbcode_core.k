namespace doc_bbcode_core;

import std;

fn tag_code(name: const u8[:]) -> i64 {
    if name == "b" { return 1; }
    if name == "i" { return 2; }
    if name == "u" { return 3; }
    if name == "code" { return 4; }
    if name == "quote" { return 5; }
    return 0;
}

namespace doc_bbcode_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}

inline fn _k_find1(s: const u8[:], c: u8) -> i64 {
    for i in s.len { if s[i] == c { return i; } }
    return -1;
}
inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn tag_code(name: const u8[:]) -> i64 {
    if name == "b" { return 1; }
    if name == "i" { return 2; }
    if name == "u" { return 3; }
    if name == "code" { return 4; }
    if name == "quote" { return 5; }
    return 0;
}

namespace doc_bbcode;

import std;
import .internal.doc_bbcode_core;

struct BbSummary {
    tag_pairs:      i64 = 0,
    text_bytes:     i64 = 0,
    max_depth_seen: i64 = 0,
}

inline fn bbcode_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unclosed_bracket"; }
    if rc == 2 { return "unknown_tag"; }
    if rc == 3 { return "mismatched_tag"; }
    return "depth_exceeded";
}

fn parse_tags(src: const u8[:], max_depth: i64, out: BbSummary&) -> i64 {
    var next = BbSummary { .. };
    var stack: i64[16] = [0; 16];
    var depth: i64     = 0;
    var p:     i64     = 0;
    while p < src.len {
        if doc_bbcode_core::_k_at(src[..], p) == 91 {
            let rel = doc_bbcode_core::_k_find1(doc_bbcode_core::_k_sub(src[..], p + 1, src.len), 93);
            if rel <= 0 {
                return 1;
            }
            let raw_tag = doc_bbcode_core::_k_sub(src[..], p + 1, p + 1 + rel);
            p = p + 2 + rel;
            if raw_tag[0] == 47 {
                let tag_id = doc_bbcode_core::tag_code(raw_tag[1..]);
                if tag_id == 0 {
                    return 2;
                }
                if depth == 0 || stack[depth - 1] != tag_id {
                    return 3;
                }
                depth -= 1;
                next.tag_pairs += 1;
            } else {
                let tag_id = doc_bbcode_core::tag_code(raw_tag);
                if tag_id == 0 {
                    return 2;
                }
                if depth >= 16 || depth + 1 > max_depth {
                    return 4;
                }
                stack[(depth) & 15] = tag_id;
                depth += 1;
                if depth > next.max_depth_seen {
                    next.max_depth_seen = depth;
                }
            }
        } else {
            next.text_bytes += 1;
            p += 1;
        }
    }
    if depth != 0 {
        return 3;
    }
    out = next;
    return 0;
}

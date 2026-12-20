import std;
import doc_bbcode from "..";

fn main() {
    var s = doc_bbcode::BbSummary { .. };
    assert(doc_bbcode::parse_tags("[quote][b]hi[/b][/quote]", 4, s) == 0);
    assert(s.tag_pairs == 2 && s.text_bytes == 2 && s.max_depth_seen == 2);

    let rc_m = doc_bbcode::parse_tags("[b][i]x[/b][/i]", 4, s);
    assert(rc_m == 3 && doc_bbcode::bbcode_diagnostic(rc_m) == "mismatched_tag");
    assert(s.tag_pairs == 2);

    var s2 = doc_bbcode::BbSummary { .. };
    assert(doc_bbcode::parse_tags("[script]x[/script]", 4, s2) == 2);

    // Unclosed bracket, unknown close tag, depth limit, unclosed tag & diagnostics
    assert(doc_bbcode::parse_tags("[unclosed", 4, s2) == 1);
    assert(doc_bbcode::parse_tags("[b]x[/bad]", 4, s2) == 2);
    assert(doc_bbcode::parse_tags("[b][i]x[/i][/b]", 1, s2) == 4);
    assert(doc_bbcode::parse_tags("[b]open", 4, s2) == 3);
    assert(doc_bbcode::bbcode_diagnostic(4) == "depth_exceeded");
    print("E2E OK");
}

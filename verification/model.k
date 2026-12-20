import std;
import doc_bbcode from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for max_d in 1..4 {
        for swap_close in 2 {
            for unknown in 2 {
                for unclosed in 2 {
                    var s = str(if unknown == 1 { "[bad]" } else { "[b][i]ok" });
                    if unknown == 1 {
                        s.append("[/bad]");
                    } else if unclosed == 1 {
                        s.append("[/i]");
                    } else if swap_close == 1 {
                        s.append("[/b][/i]");
                    } else {
                        s.append("[/i][/b]");
                    }
                    let expected = unknown == 0 && unclosed == 0 && swap_close == 0 && max_d >= 2;
                    var out = doc_bbcode::BbSummary { .. };
                    let rc = doc_bbcode::parse_tags(s[..], max_d, out);
                    let actual = rc == 0;
                    let post = if expected {
                        out.tag_pairs == 2 && out.text_bytes == 2
                    } else {
                        out.tag_pairs == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}

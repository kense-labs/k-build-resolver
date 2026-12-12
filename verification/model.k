import std;
import build_resolver from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let versions = ["1.0.3", "1.0.5", "1.0.0", "1.0.2", "1.0.1", "1.0.4"];
    for i in 64 { let a = i / 8; let b = i % 8; let low = str(">=1.0.", a); let high = str("<1.0.", b);
        let rules: (const u8[:])[2] = [low[..], high[..]]; let j = build_resolver::resolve_versions(versions, rules); let want = str("1.0.", min(5, b - 1));
        law(i, a < b && a < 6, j >= 0, if j >= 0 { versions[j] == want[..] } else { j == -1 }); }
}

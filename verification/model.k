import std;
import publish_toc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let l1s: const i64[2] = [0, 2];
    let p0s: const i64[2] = [1, 5];
    let p1s: const i64[4] = [0, 3, 5, 8];
    for li in 0..2 {
        for a in 0..2 {
            for b in 0..4 {
                let lv: const i64[2] = [1, l1s[li]];
                let pg: const i64[2] = [p0s[a], p1s[b]];
                let exp = l1s[li] >= 1 && p1s[b] >= p0s[a];
                let r = publish_toc::build_contents(lv[..], pg[..], 2);
                let post = if exp { r.rc == 0 && r.last_page == p1s[b] && r.max_depth == 2 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

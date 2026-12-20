import std;
import publish_toc from "..";

fn main() {
    let lv: const i64[3] = [1, 2, 2];
    let pg: const i64[3] = [1, 5, 12];
    let r = publish_toc::build_contents(lv[..], pg[..], 3);
    assert(r.ok && r.entry_count == 3 && r.max_depth == 2 && r.last_page == 12);

    let bad_pg: const i64[3] = [1, 10, 8];
    let bad = publish_toc::build_contents(lv[..], bad_pg[..], 3);
    assert(!bad.ok && bad.rc == 3);
    assert(publish_toc::toc_diagnostic(bad.rc) == "non_monotonic_toc_page_numbers");
    print("E2E OK");
}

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

    let e1 = publish_toc::build_contents(lv[..], pg[..], 0);
    assert(!e1.ok && e1.rc == 1);
    let bad_lv: const i64[3] = [0, 1, 2];
    let e2 = publish_toc::build_contents(bad_lv[..], pg[..], 3);
    assert(!e2.ok && e2.rc == 2);
    assert(publish_toc::toc_diagnostic(0) == "ok");
    assert(publish_toc::toc_diagnostic(1) == "empty_toc_entries");
    assert(publish_toc::toc_diagnostic(2) == "invalid_heading_level_or_page");
    print("E2E OK");
}

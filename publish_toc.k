namespace publish_toc;

import std;
import .internal.publish_toc_core;

struct TocResult {
    ok:          bool = false,
    rc:          i64  = 0,
    entry_count: i64  = 0,
    max_depth:   i64  = 0,
    last_page:   i64  = 0,
}

inline fn toc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_toc_entries"; }
    if rc == 2 { return "invalid_heading_level_or_page"; }
    return "non_monotonic_toc_page_numbers";
}

inline fn build_contents(levels: const i64[:], pages: const i64[:], n: i64) -> TocResult {
    if n <= 0 || n > 16 || n > levels.len || n > pages.len {
        return TocResult { ok: false, rc: 1, .. };
    }
    var max_d: i64 = 0;
    for i in 0..n {
        if !publish_toc_core::valid_level(levels[i]) || pages[i] <= 0 {
            return TocResult { ok: false, rc: 2, .. };
        }
        if i > 0 && pages[i] < pages[i - 1] {
            return TocResult { ok: false, rc: 3, .. };
        }
        if levels[i] > max_d { max_d = levels[i]; }
    }
    return TocResult { ok: true, rc: 0, entry_count: n, max_depth: max_d, last_page: pages[n - 1] };
}

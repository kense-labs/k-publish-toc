namespace publish_toc_core;

import std;

fn valid_level(lv: i64) -> bool {
    return lv >= 1 && lv <= 6;
}

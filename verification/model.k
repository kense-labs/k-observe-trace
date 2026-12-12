import std;
import observe_trace from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var t = observe_trace::Trace { .. }; observe_trace::start_span(t, "root", 1); observe_trace::start_span(t, "child", 3);
        let ok = observe_trace::finish(t, i / 8 - 1, i % 8);
        law(i, i / 8 == 2 && i % 8 >= 3, ok, t.spans[0].end == -1 && (if ok { t.active == 0 && t.spans[1].end == i % 8 } else { t.active == 1 && t.spans[1].end == -1 })); }
}

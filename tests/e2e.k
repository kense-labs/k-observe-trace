import std;
import observe_trace from "..";

fn main() {
    var t = observe_trace::Trace { .. }; let a = observe_trace::start_span(t, "request", 0); let b = observe_trace::start_span(t, "db", 1);
    assert(!observe_trace::finish(t, a, 2) && observe_trace::finish(t, b, 3) && !observe_trace::finish(t, b, 3) && observe_trace::finish(t, a, 4) && t.active == -1);
    print("E2E OK");
}

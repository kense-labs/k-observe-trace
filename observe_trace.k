namespace observe_trace;

import std;

struct Span { parent: i64 = -1, name: u8[..63] = "", start: i64 = 0, end: i64 = -1 }
struct Trace { spans: Span[128] = [Span { .. }; 128], n: i64 = 0, active: i64 = -1, clock: i64 = 0 }
fn start_span(t: Trace&, name: const u8[:], now: i64) -> i64 {
    if t.n >= 128 || name.len == 0 || name.len > 63 || now < t.clock { return -1; }
    t.spans[t.n] = Span { t.active, name, now, .. }; t.active = t.n; t.clock = now; t.n += 1; return t.active;
}
fn finish(t: Trace&, i: i64, now: i64) -> bool {
    if i < 0 || i >= t.n || i != t.active || now < t.clock { return false; }
    t.spans[i].end = now; t.active = t.spans[i].parent; t.clock = now; return true;
}

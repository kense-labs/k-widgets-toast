namespace widgets_toast;

import std;
import .internal.widgets_toast_core;

struct ToastQueue {
    active:      i64 = 0,
    max_visible: i64 = 3,
    next_id:     i64 = 1,
    dropped:     i64 = 0,
}

struct ToastResult {
    ok:           bool = false,
    rc:           i64  = 0,
    toast_id:     i64  = 0,
    active_count: i64  = 0,
}

inline fn toast_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_toast_payload"; }
    if rc == 2 { return "toast_queue_full"; }
    return "unknown_error";
}

inline fn show_notice(q: ToastQueue&, msg_len: i64, ttl_ms: i64, replace_oldest: bool) -> ToastResult {
    if msg_len <= 0 || ttl_ms <= 0 || q.max_visible <= 0 || q.active < 0 {
        return ToastResult { ok: false, rc: 1, active_count: q.active, .. };
    }
    if q.active >= q.max_visible {
        if !replace_oldest {
            q.dropped += 1;
            return ToastResult { ok: false, rc: 2, active_count: q.active, .. };
        }
        q.dropped += 1;
        let id = q.next_id;
        q.next_id += 1;
        return ToastResult { ok: true, rc: 0, toast_id: id, active_count: q.active };
    }
    let id = q.next_id;
    q.next_id += 1;
    q.active += 1;
    return ToastResult { ok: true, rc: 0, toast_id: id, active_count: q.active };
}

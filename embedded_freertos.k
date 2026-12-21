namespace embedded_freertos;

import std;
import .internal.embedded_freertos_core;

struct TaskNotify {
    pending: bool = false,
    value:   i64  = 0,
}

struct NotifyResult {
    ok:          bool = false,
    rc:          i64  = 0,
    value_after: i64  = 0,
}

inline fn freertos_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid FreeRTOS notify action"; }
    return "task already has pending notification (overwrite denied)";
}

inline fn notify_task(t: TaskNotify&, action: i64, val: i64) -> NotifyResult {
    if !embedded_freertos_core::action_valid(action) {
        return NotifyResult { ok: false, rc: 1, value_after: t.value };
    }
    if action == 3 && t.pending {
        return NotifyResult { ok: false, rc: 2, value_after: t.value };
    }
    if action == 1 {
        t.value = t.value | val;
    } else if action == 2 {
        t.value += 1;
    } else {
        t.value = val;
    }
    t.pending = true;
    return NotifyResult { ok: true, rc: 0, value_after: t.value };
}

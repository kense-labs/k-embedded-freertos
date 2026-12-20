import std;
import embedded_freertos from "..";

fn main() {
    var t = embedded_freertos::TaskNotify { .. };
    let r1 = embedded_freertos::notify_task(t, 3, 42);
    assert(r1.ok && r1.value_after == 42 && t.pending);

    let deny = embedded_freertos::notify_task(t, 3, 99);
    assert(!deny.ok && deny.rc == 2 && t.value == 42);
    assert(embedded_freertos::freertos_diagnostic(deny.rc) == "task already has pending notification (overwrite denied)");
    let e1 = embedded_freertos::notify_task(t, 99, 0);
    assert(!e1.ok && e1.rc == 1);
    let inc = embedded_freertos::notify_task(t, 2, 0);
    assert(inc.ok && inc.value_after == 43);
    print("E2E OK");
}

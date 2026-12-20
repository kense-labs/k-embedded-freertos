import std;
import embedded_freertos from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pend in 0..2 {
        for act in 0..5 {
            for v0 in 0..2 {
                let init_v = v0 * 4;
                var t = embedded_freertos::TaskNotify { pending: pend == 1, value: init_v };
                let exp = act >= 1 && act <= 3 && !(act == 3 && pend == 1);
                let want_v = if act == 1 { init_v | 2 } else if act == 2 { init_v + 1 } else { 2 };
                let r = embedded_freertos::notify_task(t, act, 2);
                let post = if exp { r.rc == 0 && t.value == want_v && t.pending } else { r.rc > 0 && t.value == init_v };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

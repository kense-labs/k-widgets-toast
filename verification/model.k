import std;
import widgets_toast from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for act in 0..3 {
        for ml_i in 0..2 {
            for ttl_i in 0..2 {
                for rep_i in 0..2 {
                    let ml = if ml_i == 0 { 0 } else { 10 };
                    let ttl = if ttl_i == 0 { 0 } else { 1500 };
                    let rep = rep_i == 1;
                    var q = widgets_toast::ToastQueue { active: act, max_visible: 2, next_id: 1, dropped: 0 };
                    let valid = ml > 0 && ttl > 0;
                    let exp = valid && (act < 2 || rep);
                    let r = widgets_toast::show_notice(q, ml, ttl, rep);
                    let post = if exp {
                        r.rc == 0 && r.toast_id == 1 && q.active <= 2 && q.active == (if act < 2 { act + 1 } else { act })
                    } else {
                        r.rc > 0 && r.toast_id == 0 && q.active == act
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}

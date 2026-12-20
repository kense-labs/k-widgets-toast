import std;
import widgets_toast from "..";

fn main() {
    var q = widgets_toast::ToastQueue { active: 0, max_visible: 2, next_id: 1, dropped: 0 };
    let r1 = widgets_toast::show_notice(q, 12, 3000, false);
    let r2 = widgets_toast::show_notice(q, 8, 2000, false);
    assert(r1.ok && r2.ok && r2.toast_id == 2 && q.active == 2);

    let full = widgets_toast::show_notice(q, 5, 1000, false);
    assert(!full.ok && full.rc == 2 && q.dropped == 1);
    assert(widgets_toast::toast_diagnostic(full.rc) == "toast_queue_full");

    let rep = widgets_toast::show_notice(q, 5, 1000, true);
    assert(rep.ok && rep.toast_id == 3 && q.active == 2 && q.dropped == 2);
    assert(widgets_toast::toast_diagnostic(0) == "ok");
    assert(widgets_toast::toast_diagnostic(1) == "invalid_toast_payload");
    assert(widgets_toast::toast_diagnostic(2) == "toast_queue_full");
    assert(widgets_toast::toast_diagnostic(99) == "unknown_error");
    var cov_sp_1 = widgets_toast::ToastQueue { active: 0, max_visible: 2, next_id: 1, dropped: 0 };
    let cov_r_1 = widgets_toast::show_notice(cov_sp_1, 0, 3000, false);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}

#[path = "../../bindings/merui.rs"]
pub mod merui;
use merui::*;

fn main() {
    // SAFETY: the UI stays on the main thread and every string is a static C literal.
    unsafe {
        assert_eq!(mer_version(), 1);
        if std::env::args().any(|arg| arg == "--smoke") {
            return;
        }
        assert_ne!(mer_open(c"MerUI for Rust".as_ptr()), 0);
        mer_heading(c"Reading progress".as_ptr());
        let progress = mer_progress(0);
        let advance = mer_button(c"Finish chapter".as_ptr());
        let mut percent = 0;
        loop {
            let event = mer_next();
            if event == 0 { break; }
            if event == advance {
                percent += 20;
                mer_set_progress(progress, percent);
                if percent == 100 {
                    mer_set_text(advance, c"All chapters complete".as_ptr());
                    mer_enable(advance, 0);
                }
            }
        }
        mer_close();
    }
}

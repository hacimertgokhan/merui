//! Call on the macOS main thread. Raw C strings are copied during the call.
use std::ffi::c_char;
unsafe extern "C" {
    pub fn mer_version() -> u32;
    pub fn mer_open(title: *const c_char) -> i32;
    pub fn mer_card(title: *const c_char, subtitle: *const c_char, style: i32) -> i32;
    pub fn mer_end_card() -> i32;
    pub fn mer_badge(text: *const c_char, tone: i32) -> i32;
    pub fn mer_profile(initials: *const c_char, name: *const c_char, detail: *const c_char) -> i32;
    pub fn mer_banner(title: *const c_char, message: *const c_char, tone: i32) -> i32;
    pub fn mer_stat(title: *const c_char, amount: *const c_char, detail: *const c_char) -> i32;
    pub fn mer_detail(title: *const c_char, content: *const c_char) -> i32;
    pub fn mer_heading(text: *const c_char) -> i32;
    pub fn mer_label(text: *const c_char) -> i32;
    pub fn mer_button(text: *const c_char) -> i32;
    pub fn mer_check(text: *const c_char, on: i32) -> i32;
    pub fn mer_progress(percent: i32) -> i32;
    pub fn mer_divider() -> i32;
    pub fn mer_section(title: *const c_char) -> i32;
    pub fn mer_secondary(title: *const c_char) -> i32;
    pub fn mer_input(placeholder: *const c_char) -> i32;
    pub fn mer_search(placeholder: *const c_char) -> i32;
    pub fn mer_password(placeholder: *const c_char) -> i32;
    pub fn mer_toggle(title: *const c_char, on: i32) -> i32;
    pub fn mer_slider(title: *const c_char, percent: i32) -> i32;
    pub fn mer_select(title: *const c_char, items: *const c_char, index: i32) -> i32;
    pub fn mer_segments(items: *const c_char, index: i32) -> i32;
    pub fn mer_value(id: i32) -> i32;
    pub fn mer_set_value(id: i32, value: i32) -> i32;
    pub fn mer_theme(mode: i32) -> i32;
    pub fn mer_read(id: i32, data: *mut c_char, capacity: usize) -> i32;
    pub fn mer_next() -> i32;
    pub fn mer_checked(id: i32) -> i32;
    pub fn mer_set_text(id: i32, text: *const c_char) -> i32;
    pub fn mer_set_progress(id: i32, percent: i32) -> i32;
    pub fn mer_enable(id: i32, on: i32) -> i32;
    pub fn mer_close();
}

//! Call on the macOS main thread. Raw C strings are copied during the call.
use std::ffi::c_char;
unsafe extern "C" {
    pub fn mer_version() -> u32;
    pub fn mer_open(title: *const c_char) -> i32;
    pub fn mer_heading(text: *const c_char) -> i32;
    pub fn mer_label(text: *const c_char) -> i32;
    pub fn mer_button(text: *const c_char) -> i32;
    pub fn mer_check(text: *const c_char, on: i32) -> i32;
    pub fn mer_progress(percent: i32) -> i32;
    pub fn mer_divider() -> i32;
    pub fn mer_next() -> i32;
    pub fn mer_checked(id: i32) -> i32;
    pub fn mer_set_text(id: i32, text: *const c_char) -> i32;
    pub fn mer_set_progress(id: i32, percent: i32) -> i32;
    pub fn mer_enable(id: i32, on: i32) -> i32;
    pub fn mer_close();
}

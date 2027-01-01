#pragma once
#include "merui.h"
#include <stdexcept>

namespace merui {
class Window {
public:
    explicit Window(const char* title) {
        if (!mer_open(title)) throw std::runtime_error("Could not create MerUI window");
    }
    Window(const Window&) = delete;
    Window& operator=(const Window&) = delete;
    ~Window() { mer_close(); }
    int section(const char *title) const { return mer_section(title); }
    int secondary(const char *title) const { return mer_secondary(title); }
    int input(const char *placeholder) const { return mer_input(placeholder); }
    int search(const char *placeholder) const { return mer_search(placeholder); }
    int password(const char *placeholder) const { return mer_password(placeholder); }
    int toggle(const char *title, int32_t on) const { return mer_toggle(title, on); }
    int slider(const char *title, int32_t percent) const { return mer_slider(title, percent); }
    int select(const char *title, const char *items, int32_t index) const { return mer_select(title, items, index); }
    int segments(const char *items, int32_t index) const { return mer_segments(items, index); }
    int value(int32_t id) const { return mer_value(id); }
    int set_value(int32_t id, int32_t value) const { return mer_set_value(id, value); }
    int theme(int32_t mode) const { return mer_theme(mode); }
    int read(int id, char* data, size_t capacity) const { return mer_read(id, data, capacity); }
    int next() const { return mer_next(); }
    int card(const char *title, const char *subtitle, int32_t style) const { return mer_card(title, subtitle, style); }
    int end_card() const { return mer_end_card(); }
    int badge(const char *text, int32_t tone) const { return mer_badge(text, tone); }
    int profile(const char *initials, const char *name, const char *detail) const { return mer_profile(initials, name, detail); }
    int banner(const char *title, const char *message, int32_t tone) const { return mer_banner(title, message, tone); }
    int stat(const char *title, const char *amount, const char *detail) const { return mer_stat(title, amount, detail); }
    int detail(const char *title, const char *content) const { return mer_detail(title, content); }
    int modal(const char *trigger, const char *title, const char *message, const char *confirm) const { return mer_modal(trigger, title, message, confirm); }
    int toast(const char *trigger, const char *message) const { return mer_toast(trigger, message); }
    int tooltip(int32_t handle, const char *message) const { return mer_tooltip(handle, message); }
    int tabs(const char *items, const char *pages, int32_t index) const { return mer_tabs(items, pages, index); }
    int sidebar(const char *items, const char *pages, int32_t index) const { return mer_sidebar(items, pages, index); }
    int table(const char *headers, const char *rows, int32_t index) const { return mer_table(headers, rows, index); }
    int date_picker(const char *title, int32_t date) const { return mer_date_picker(title, date); }
    int calendar(int32_t date) const { return mer_calendar(date); }
    int context_menu(const char *trigger, const char *items) const { return mer_context_menu(trigger, items); }
    int popover(const char *trigger, const char *title, const char *message) const { return mer_popover(trigger, title, message); }
    int toolbar(const char *items) const { return mer_toolbar(items); }
    int accordion(const char *title, const char *message, int32_t expanded) const { return mer_accordion(title, message, expanded); }
    int color_picker(const char *title, int32_t rgb) const { return mer_color_picker(title, rgb); }
    int time_picker(const char *title, int32_t minutes) const { return mer_time_picker(title, minutes); }
    int stepper(const char *title, int32_t minimum, int32_t maximum, int32_t value) const { return mer_stepper(title, minimum, maximum, value); }
    int radio_group(const char *items, int32_t index) const { return mer_radio_group(items, index); }
    int tree_view(const char *paths, int32_t index) const { return mer_tree_view(paths, index); }
    int split_view(const char *left, const char *right, int32_t percent) const { return mer_split_view(left, right, percent); }
    int command_palette(const char *trigger, const char *items) const { return mer_command_palette(trigger, items); }
    int breadcrumb(const char *items, int32_t index) const { return mer_breadcrumb(items, index); }
    int pagination(int32_t pages, int32_t page) const { return mer_pagination(pages, page); }
    int file_picker(const char *trigger) const { return mer_file_picker(trigger); }
    int skeleton(int32_t lines, int32_t active) const { return mer_skeleton(lines, active); }
    int spinner(const char *title, int32_t active) const { return mer_spinner(title, active); }
    int avatar(const char *initials, int32_t tone) const { return mer_avatar(initials, tone); }
    int tag_input(const char *placeholder, const char *tags) const { return mer_tag_input(placeholder, tags); }
    int combobox(const char *title, const char *items, int32_t index) const { return mer_combobox(title, items, index); }
    int notification_center(const char *trigger, const char *items) const { return mer_notification_center(trigger, items); }
    int drawer(const char *trigger, const char *title, const char *items) const { return mer_drawer(trigger, title, items); }
    int data_grid(const char *headers, const char *rows, int32_t index) const { return mer_data_grid(headers, rows, index); }
    int menu_bar(const char *menus) const { return mer_menu_bar(menus); }
    int status_bar(const char *message, const char *detail) const { return mer_status_bar(message, detail); }
    int list_view(const char *items, int32_t index) const { return mer_list_view(items, index); }
    int timeline(const char *items, int32_t index) const { return mer_timeline(items, index); }
    int carousel(const char *paths, int32_t index) const { return mer_carousel(paths, index); }
    int image_viewer(const char *path, int32_t zoom) const { return mer_image_viewer(path, zoom); }
    int heading(const char* text) const { return mer_heading(text); }
    int label(const char* text) const { return mer_label(text); }
    int button(const char* text) const { return mer_button(text); }
    int check(const char* text, bool on=false) const { return mer_check(text, on); }
    int progress(int percent) const { return mer_progress(percent); }
    int divider() const { return mer_divider(); }
    bool checked(int id) const { return mer_checked(id) != 0; }
    bool text(int id, const char* value) const { return mer_set_text(id, value) != 0; }
    bool update(int id, int percent) const { return mer_set_progress(id, percent) != 0; }
    bool enable(int id, bool on) const { return mer_enable(id, on) != 0; }
};
}

#ifndef MERUI_H
#define MERUI_H
#include <stddef.h>
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif

/* Main thread only. Strings are borrowed UTF-8 and copied before return.
   One window at a time. Positive IDs identify controls and action events.
   Zero indicates a closed window or a failed operation. */
uint32_t mer_version(void);
int32_t mer_open(const char *title);
/* Cards group the following controls until mer_end_card(). Do not nest cards.
   Styles: 0 surface, 1 tinted, 2 outline. Tones: 0 info, 1 success, 2 warning, 3 error. */
int32_t mer_card(const char *title, const char *subtitle, int32_t style);
int32_t mer_end_card(void);
int32_t mer_badge(const char *text, int32_t tone);
int32_t mer_profile(const char *initials, const char *name, const char *detail);
int32_t mer_banner(const char *title, const char *message, int32_t tone);
int32_t mer_stat(const char *title, const char *amount, const char *detail);
int32_t mer_detail(const char *title, const char *content);
/* Modal and toast create triggers. Modal value is -1 before a response, 1 for
   confirm or 0 for cancel. Tooltip returns success for an existing handle.
   Separate items, pages and columns with | and table rows with LF.
   Tabs, sidebar and table use zero-based selection indices. */
int32_t mer_modal(const char *trigger, const char *title, const char *message, const char *confirm);
int32_t mer_toast(const char *trigger, const char *message);
int32_t mer_tooltip(int32_t handle, const char *message);
int32_t mer_tabs(const char *items, const char *pages, int32_t index);
int32_t mer_sidebar(const char *items, const char *pages, int32_t index);
int32_t mer_table(const char *headers, const char *rows, int32_t index);
/* Gregorian dates use YYYYMMDD (19000101..99991231). Accordion uses 0/1.
   Menu and toolbar items use |. Their last action index starts at -1.
   Popover emits its handle when opened. */
int32_t mer_date_picker(const char *title, int32_t date);
int32_t mer_calendar(int32_t date);
int32_t mer_context_menu(const char *trigger, const char *items);
int32_t mer_popover(const char *trigger, const char *title, const char *message);
int32_t mer_toolbar(const char *items);
int32_t mer_accordion(const char *title, const char *message, int32_t expanded);
/* RGB is 0xRRGGBB. Time is minutes since midnight. Stepper bounds are
   inclusive and nonnegative. Use | between options or tree paths, and /
   between levels. List parents first. Split width is 15..85 percent. */
int32_t mer_color_picker(const char *title, int32_t rgb);
int32_t mer_time_picker(const char *title, int32_t minutes);
int32_t mer_stepper(const char *title, int32_t minimum, int32_t maximum, int32_t value);
int32_t mer_radio_group(const char *items, int32_t index);
int32_t mer_tree_view(const char *paths, int32_t index);
int32_t mer_split_view(const char *left, const char *right, int32_t percent);
/* Separate commands and breadcrumbs with |. Indices start at zero.
   Pagination starts at 1. Read the selected file path with mer_read.
   Skeleton takes 1..12 lines. Loading indicators use 1 to show, 0 to hide. */
int32_t mer_command_palette(const char *trigger, const char *items);
int32_t mer_breadcrumb(const char *items, int32_t index);
int32_t mer_pagination(int32_t pages, int32_t page);
int32_t mer_file_picker(const char *trigger);
int32_t mer_skeleton(int32_t lines, int32_t active);
int32_t mer_spinner(const char *title, int32_t active);
/* Avatar tones are 0..3. Separate tags, choices and columns with |.
   Use mer_read for committed tags and combobox text. Panel actions and
   grid selections use original zero-based indices, including after sorting. */
int32_t mer_avatar(const char *initials, int32_t tone);
int32_t mer_tag_input(const char *placeholder, const char *tags);
int32_t mer_combobox(const char *title, const char *items, int32_t index);
int32_t mer_notification_center(const char *trigger, const char *items);
int32_t mer_drawer(const char *trigger, const char *title, const char *items);
int32_t mer_data_grid(const char *headers, const char *rows, int32_t index);
/* Menu groups use LF, with a heading and commands separated by |.
   Command, list, timeline and carousel indices start at zero.
   Images use local paths. Separate carousel paths with |.
   Viewer zoom is 100..300 percent of the fitted image. */
int32_t mer_menu_bar(const char *menus);
int32_t mer_status_bar(const char *message, const char *detail);
int32_t mer_list_view(const char *items, int32_t index);
int32_t mer_timeline(const char *items, int32_t index);
int32_t mer_carousel(const char *paths, int32_t index);
int32_t mer_image_viewer(const char *path, int32_t zoom);
int32_t mer_heading(const char *text);
int32_t mer_label(const char *text);
int32_t mer_button(const char *title);
int32_t mer_check(const char *title, int32_t checked);
int32_t mer_progress(int32_t percent);
int32_t mer_divider(void);
/* Choice labels are separated by |. Selection indices start at zero.
   Slider values are 0..100. Themes: 0 system, 1 light, 2 dark.
   mer_value returns -1 for an invalid or unsupported handle.
   mer_read returns UTF-8 byte count excluding NUL or -1 on failure.
   Only a buffer larger than the result receives a NUL-terminated copy. */
int32_t mer_read(int32_t id, char *buffer, size_t capacity);
int32_t mer_section(const char *title);
int32_t mer_secondary(const char *title);
int32_t mer_input(const char *placeholder);
int32_t mer_search(const char *placeholder);
int32_t mer_password(const char *placeholder);
int32_t mer_toggle(const char *title, int32_t on);
int32_t mer_slider(const char *title, int32_t percent);
int32_t mer_select(const char *title, const char *items, int32_t index);
int32_t mer_segments(const char *items, int32_t index);
int32_t mer_value(int32_t id);
int32_t mer_set_value(int32_t id, int32_t value);
int32_t mer_theme(int32_t mode);
int32_t mer_next(void);
int32_t mer_checked(int32_t id);
int32_t mer_set_text(int32_t id, const char *text);
int32_t mer_set_progress(int32_t id, int32_t percent);
int32_t mer_enable(int32_t id, int32_t enabled);
void mer_close(void);
#ifdef __cplusplus
}
#endif
#endif

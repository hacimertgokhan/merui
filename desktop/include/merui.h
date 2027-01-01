#ifndef MERUI_H
#define MERUI_H
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif

/* Main thread only. Strings are borrowed UTF-8 and copied before return.
   One window at a time. Positive IDs identify controls and action events.
   Zero indicates a closed window or a failed operation. */
uint32_t mer_version(void);
int32_t mer_open(const char *title);
int32_t mer_heading(const char *text);
int32_t mer_label(const char *text);
int32_t mer_button(const char *title);
int32_t mer_check(const char *title, int32_t checked);
int32_t mer_progress(int32_t percent);
int32_t mer_divider(void);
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

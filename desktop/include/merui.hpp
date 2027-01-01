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
    int next() const { return mer_next(); }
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

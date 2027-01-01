#include "merui.hpp"

int main(int argc, char**) {
    if (argc > 1) return mer_version() != 1;
    merui::Window app("MerUI for C++");
    app.heading("Notifications");
    auto setting = app.check("Enable notifications");
    auto status = app.label("Notifications are off.");
    while (auto event = app.next()) {
        if (event == setting)
            app.text(status, app.checked(setting) ? "Notifications are on." : "Notifications are off.");
    }
}

#include "merui.h"

int main(int argc, char **argv) {
    (void)argv;
    if (argc > 1) return mer_version() != 1;
    if (!mer_open("MerUI for C")) return 1;
    mer_heading("Workspace");
    int status = mer_label("Waiting for your first action.");
    int start = mer_button("Start session");
    int event;
    while ((event = mer_next())) {
        if (event == start) {
            mer_set_text(status, "Session started.");
            mer_enable(start, 0);
        }
    }
    mer_close();
    return 0;
}

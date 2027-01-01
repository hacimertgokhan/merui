#import <AppKit/AppKit.h>
#include "merui.h"
#include <assert.h>
#include <unistd.h>

// Capture only MerUI's own content view, without desktop pixels or other windows.
static void snapshot(int mode, NSString *path) {
    assert(mer_open("MerUI Preview"));
    assert(mer_theme(mode));
    if (getenv("MERUI_CARDS")) {
        mer_heading("Team workspace");
        mer_card("Design library","Shared with 8 members",0);
        mer_profile("AL","Avery Lee","Workspace owner");
        mer_divider();
        mer_detail("Storage","12 GB of 20 GB");
        mer_progress(60);
        mer_toggle("Sync automatically",1);
        mer_end_card();
        mer_badge("Synced",1);
        mer_stat("Files updated","1,248","+12% this week");
        mer_banner("Storage update","Your plan renews on June 1.",0);
    } else {
    mer_heading("Workspace");
    mer_label("Customize the way your editor looks and feels.");
    mer_section("Appearance");
    mer_segments("System|Light|Dark", mode);
    mer_select("Text size","Small|Medium|Large",1);
    mer_slider("Zoom level",65);
    mer_section("Editing");
    mer_toggle("Show line numbers",1);
    mer_toggle("Wrap long lines",0);
    mer_divider();
    mer_secondary("Restore defaults");
    mer_button("Review settings");
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 400 * NSEC_PER_MSEC),dispatch_get_main_queue(),^{
        for (NSWindow *window in NSApp.windows) {
            if (![window.title isEqualToString:@"MerUI Preview"] || !window.visible) continue;
            NSView *view = window.contentView;
            [view layoutSubtreeIfNeeded];
            NSBitmapImageRep *bitmap = [view bitmapImageRepForCachingDisplayInRect:view.bounds];
            [view cacheDisplayInRect:view.bounds toBitmapImageRep:bitmap];
            NSData *png = [bitmap representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
            assert([png writeToFile:path atomically:YES]);
            [window close];
            return;
        }
        abort();
    });
    assert(mer_next()==0);
    mer_close();
}
int main(void) {
    @autoreleasepool {
        alarm(12);
        snapshot(1,getenv("MERUI_CARDS") ? @"cards-light.png" : @"light.png");
        snapshot(2,getenv("MERUI_CARDS") ? @"cards-dark.png" : @"dark.png");
    }
}

#import <AppKit/AppKit.h>
#include "merui.h"
#include <assert.h>
#include <unistd.h>

// Capture only MerUI's own content view, without desktop pixels or other windows.
static void snapshot(int mode, NSString *path) {
    assert(mer_open("MerUI Preview"));
    assert(mer_theme(mode));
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
        snapshot(1,@"light.png");
        snapshot(2,@"dark.png");
    }
}

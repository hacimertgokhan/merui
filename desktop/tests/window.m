#include "controls.h"
#import <AppKit/AppKit.h>
#import "merui.h"
#include <assert.h>
#include <unistd.h>

static NSWindow *testWindow(void) {
    for (NSWindow *window in NSApp.windows)
        if ([window.title isEqualToString:@"MerUI test"]) return window;
    abort();
}

static void click(int32_t handle) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 150 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
        NSWindow *window = testWindow();
        NSButton *button = (NSButton *)[window.contentView viewWithTag:handle];
        assert([button isKindOfClass:NSButton.class]);
        [button performClick:nil];
    });
}

int main(void) {
    @autoreleasepool {
        setbuf(stdout, NULL);
        alarm(15);
        controls();
        assert(mer_open("MerUI test"));
        assert(!mer_open("Second"));
        assert(mer_heading("Release checklist"));
        int status = mer_label("Choose both checks to prepare a build.");
        assert(status && mer_divider());
        assert(mer_card("Preflight","",1));
        int first = mer_check("Tests passed", 0);
        int second = mer_check("Documentation updated", 1);
        int bar = mer_progress(50);
        assert(mer_end_card());
        int toolbar = mer_toolbar("New|Copy|Share");
        int toast = mer_toast("Save","Saved");
        int modal = mer_modal("Review","Publish?","Visible to everyone.","Publish");
        assert(mer_tooltip(toast,"Save changes"));
        int done = mer_button("Prepare build");
        assert(first && second && done && bar);
        assert(!mer_checked(first) && mer_checked(second));
        assert(!mer_set_progress(status, 90));
        assert(!mer_set_progress(bar, 101));
        assert(!mer_set_text(bar, "invalid"));
        assert(mer_enable(done, 0));
        click(first);
        assert(mer_next() == first);
        puts("Checkbox event passed.");
        assert(mer_checked(first));
        assert(mer_set_progress(bar, 100));
        assert(mer_set_text(status, "Ready to prepare a build."));
        assert(mer_enable(done, 1));
        if (getenv("MERUI_SNAPSHOT")) {
            NSView *view = testWindow().contentView;
            [view layoutSubtreeIfNeeded];
            NSBitmapImageRep *bitmap = [view bitmapImageRepForCachingDisplayInRect:view.bounds];
            [view cacheDisplayInRect:view.bounds toBitmapImageRep:bitmap];
            NSData *png = [bitmap representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
            assert([png writeToFile:@"checklist.png" atomically:YES]);
        }
        for (int i=0;i<2;i++) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,100*NSEC_PER_MSEC),dispatch_get_main_queue(),^{
                NSSegmentedControl *bar = (NSSegmentedControl *)[testWindow().contentView viewWithTag:toolbar];
                bar.selectedSegment = 1;
                [bar sendAction:bar.action to:bar.target];
                assert(bar.selectedSegment == -1);
            });
            assert(mer_next()==toolbar && mer_value(toolbar)==1);
        }
        click(toast);
        assert(mer_next()==toast);
        assert([[[testWindow().contentView viewWithTag:toast] toolTip] isEqual:@"Save changes"]);
        click(modal);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,800*NSEC_PER_MSEC),dispatch_get_main_queue(),^{
            NSWindow *sheet = testWindow().attachedSheet;
            assert(sheet);
            [testWindow() endSheet:sheet returnCode:NSAlertFirstButtonReturn];
        });
        assert(mer_next()==modal && mer_value(modal)==1);
        int tags = mer_tag_input("Add tag","Design|Desktop");
        int grid = mer_data_grid("Project|Files","Studio|24\nAtlas|8\nOrbit|12",0);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,150*NSEC_PER_MSEC),dispatch_get_main_queue(),^{
            NSTokenField *input = (NSTokenField *)[testWindow().contentView viewWithTag:tags];
            [input sendAction:input.action to:input.target];
            NSTableView *table = (NSTableView *)[testWindow().contentView viewWithTag:grid];
            table.sortDescriptors = @[table.tableColumns[1].sortDescriptorPrototype];
            assert(mer_value(grid)==0 && table.selectedRow==2);
            assert(mer_set_value(grid,2) && table.selectedRow==1);
        });
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,350*NSEC_PER_MSEC),dispatch_get_main_queue(),^{
            NSTableView *table = (NSTableView *)[testWindow().contentView viewWithTag:grid];
            [table selectRowIndexes:[NSIndexSet indexSetWithIndex:0] byExtendingSelection:NO];
        });
        assert(mer_next()==grid && mer_value(grid)==1);
        puts("Unchanged tags stayed silent and grid selection followed its original row.");
        click(done);
        assert(mer_next() == done);
        puts("Button event passed.");
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 150 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
            [testWindow() close];
        });
        assert(mer_next() == 0);
        mer_close();
        assert(mer_open("Fresh window"));
        assert(!mer_enable(done, 1));
        mer_close();
        puts("Window events, updates, close and stale handles passed.");
    }
}

#import <AppKit/AppKit.h>
#import "merui.h"

static BOOL dark(NSView *view) {
    return [[view.effectiveAppearance bestMatchFromAppearancesWithNames:
        @[NSAppearanceNameAqua, NSAppearanceNameDarkAqua]] isEqual:NSAppearanceNameDarkAqua];
}

@interface MerSurface : NSView
@end
@implementation MerSurface
- (BOOL)isFlipped { return YES; }
- (BOOL)isOpaque { return YES; }
- (void)drawRect:(NSRect)dirtyRect {
    [[NSColor colorWithWhite:dark(self) ? 0.145 : 0.954 alpha:1] setFill];
    NSRectFill(dirtyRect);
}
@end

@interface MerRow : NSView
@property(nonatomic) NSInteger variant;
@property(nonatomic,strong) NSColor *tint;
@property(nonatomic) CGFloat radius;
@end
@implementation MerRow
- (void)drawRect:(NSRect)dirtyRect {
    NSBezierPath *shape = [NSBezierPath bezierPathWithRoundedRect:NSInsetRect(self.bounds,0.5,0.5)
                                                         xRadius:self.radius ?: 11 yRadius:self.radius ?: 11];
    NSColor *base = [NSColor colorWithWhite:dark(self) ? 0.205 : 1 alpha:1];
    if (self.variant != 2) {
        [(self.tint ? [self.tint colorWithAlphaComponent:0.12] : base) setFill];
        [shape fill];
    }
    [[(self.tint ?: NSColor.separatorColor) colorWithAlphaComponent:self.tint ? 0.28 : 0.15] setStroke];
    [shape stroke];
}
@end

@interface MerTabs : NSTabView
@property(nonatomic) NSInteger handle;
@end
@implementation MerTabs
@end

@interface MerTags : NSTokenField
@property(nonatomic,copy) NSArray *committed;
@end
@implementation MerTags
@end

@interface MerOverlay : NSObject
@property(nonatomic,copy) NSString *heading;
@property(nonatomic,copy) NSArray<NSString *> *items;
@property(nonatomic,strong) NSMutableIndexSet *readItems;
@property(nonatomic,strong) NSButton *shade;
@property(nonatomic,weak) NSButton *trigger;
- (void)present:(NSButton *)sender;
@end

@interface MerMedia : NSStackView
@property(nonatomic) int32_t handle, current;
@property(nonatomic) BOOL zoomable;
@property(nonatomic,copy) NSArray<NSImage *> *images;
@property(nonatomic,strong) NSScrollView *viewport;
@property(nonatomic,strong) NSImageView *picture;
@property(nonatomic,strong) NSTextField *caption;
@property(nonatomic,strong) NSButton *back, *next;
- (BOOL)displayValue:(int32_t)value;
@end
@interface MerList : NSTableView <NSTableViewDataSource,NSTableViewDelegate>
@property(nonatomic) BOOL timeline;
@property(nonatomic,copy) NSArray *rows;
@property(nonatomic,copy) NSArray<NSNumber *> *order;
@property(nonatomic,copy) NSArray *pages;
@property(nonatomic,strong) NSTextField *detail;
@property(nonatomic) BOOL silent;
@end

static NSDate *parseDate(NSInteger value) {
    if (value < 19000101 || value > 99991231) return nil;
    NSDateComponents *parts = [NSDateComponents new];
    parts.calendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    parts.year = value/10000;
    parts.month = value/100%100;
    parts.day = value%100;
    parts.hour = 12;
    return parts.isValidDate ? parts.date : nil;
}

@interface MerStepper : NSStepper
@property(nonatomic,strong) NSTextField *readout;
@end
@implementation MerStepper
@end
@interface MerRadios : NSStackView
@property(nonatomic) int32_t handle;
- (void)chooseRadio:(NSButton *)sender;
@end
@interface MerTree : NSOutlineView <NSOutlineViewDelegate, NSOutlineViewDataSource>
@property(nonatomic,copy) NSArray<NSString *> *paths;
@property(nonatomic,strong) NSMutableDictionary<NSString *,NSMutableArray *> *children;
@property(nonatomic) BOOL silent;
- (void)selectPath:(NSInteger)index;
@end
@interface MerSplit : NSSplitView <NSSplitViewDelegate>
@property(nonatomic) int32_t handle;
@property(nonatomic) int32_t percent;
@end

@interface MerNav : NSStackView
@property(nonatomic) int32_t handle, current, count;
@property(nonatomic,strong) NSTextField *caption;
@property(nonatomic) BOOL disabled;
- (void)move:(NSButton *)sender;
- (void)refresh;
@end
@interface MerLoading : NSView
@property(nonatomic) int32_t lines;
@property(nonatomic,strong) NSProgressIndicator *wheel;
@property(nonatomic,strong) NSTimer *timer;
- (void)showLoading:(BOOL)active;
@end
@interface MerPalette : NSObject <NSSearchFieldDelegate,NSTableViewDataSource,NSTableViewDelegate>
@property(nonatomic,copy) NSArray<NSString *> *items;
@property(nonatomic,strong) NSMutableArray<NSNumber *> *matches;
@property(nonatomic,strong) NSTableView *table;
@property(nonatomic,strong) NSSearchField *query;
@property(nonatomic,strong) NSAlert *alert;
- (void)open:(NSButton *)sender;
@end

@interface MerWindow : NSObject <NSWindowDelegate,NSTabViewDelegate>
@property(nonatomic,strong) NSMutableDictionary *actions;
@property(nonatomic,strong) NSMutableDictionary *answers;
@property(nonatomic,strong) NSMutableDictionary *files;
@property(nonatomic,strong) NSMutableDictionary *panels;
@property(nonatomic,strong) NSView *toast;
@property(nonatomic,strong) NSWindow *window;
@property(nonatomic,strong) NSStackView *stack;
@property(nonatomic,strong) NSStackView *card;
@property(nonatomic,strong) NSMutableDictionary<NSNumber *, NSView *> *controls;
@property(nonatomic,strong) NSMutableIndexSet *checks;
@property(nonatomic,strong) NSScrollView *scroll;
@property(nonatomic) int32_t event;
@property(nonatomic) BOOL closed;
@property(nonatomic) BOOL waiting;
@property(nonatomic) BOOL hasOverlay;
@end

@implementation MerWindow
- (void)wake {
    if (!self.waiting) return;
    [NSApp stop:nil];
    // Programmatic actions can fire between events while the run loop is asleep.
    NSEvent *tick = [NSEvent otherEventWithType:NSEventTypeApplicationDefined
        location:NSZeroPoint modifierFlags:0 timestamp:0 windowNumber:0
        context:nil subtype:0 data1:0 data2:0];
    [NSApp postEvent:tick atStart:YES];
}
- (void)choose:(NSMenuItem *)item {
    NSNumber *key = item.representedObject;
    self.answers[key] = @(item.tag);
    self.event = key.intValue;
    [self wake];
}
- (void)openMenu:(NSButton *)button {
    [button.menu popUpMenuPositioningItem:nil atLocation:NSMakePoint(0,NSMinY(button.bounds)) inView:button];
}
- (void)pickFile:(NSButton *)sender {
    NSOpenPanel *panel = [NSOpenPanel openPanel];
    panel.canChooseDirectories = NO;
    panel.allowsMultipleSelection = NO;
    NSNumber *key = @(sender.tag);
    [panel beginSheetModalForWindow:self.window completionHandler:^(NSModalResponse result){
        if (result!=NSModalResponseOK || !panel.URL.path || self.closed) return;
        self.files[key] = panel.URL.path;
        sender.title = panel.URL.lastPathComponent;
        self.event = key.intValue;
        [self wake];
    }];
}
- (void)activate:(NSControl *)sender {
    if ([sender isKindOfClass:MerTags.class]) {
        MerTags *tags = (MerTags *)sender;
        NSArray *current = tags.objectValue ?: @[];
        if ([tags.committed isEqualToArray:current]) return;
        tags.committed = current;
    }
    if ([sender isKindOfClass:MerStepper.class])
        ((MerStepper *)sender).readout.integerValue = sender.integerValue;
    NSObject *panel = self.panels[@(sender.tag)];
    if ([panel isKindOfClass:NSPopover.class]) {
        NSPopover *pop = (NSPopover *)panel;
        pop.animates = !NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion;
        [pop showRelativeToRect:sender.bounds ofView:sender preferredEdge:NSRectEdgeMaxY];
    } else if (panel) {
        [(NSView *)panel setHidden:((NSButton *)sender).state == NSControlStateValueOff];
    }
    if ([sender isKindOfClass:NSSegmentedControl.class] && self.answers[@(sender.tag)]) {
        NSSegmentedControl *bar = (NSSegmentedControl *)sender;
        self.answers[@(sender.tag)] = @(bar.selectedSegment);
        bar.selectedSegment = -1;
    }
    NSNumber *key = @(sender.tag);
    NSArray *config = self.actions[key];
    if (config.count == 3) {
        NSAlert *alert = [NSAlert new];
        alert.messageText = config[0];
        alert.informativeText = config[1];
        [alert addButtonWithTitle:config[2]];
        [alert addButtonWithTitle:@"Cancel"].keyEquivalent = @"\e";
        [alert beginSheetModalForWindow:self.window completionHandler:^(NSModalResponse result) {
            self.answers[key] = @(result == NSAlertFirstButtonReturn);
            self.event = key.intValue;
            [self wake];
        }];
        return;
    }
    if (config.count == 1) {
        [self.toast removeFromSuperview];
        NSTextField *note = [NSTextField labelWithString:config[0]];
        note.textColor = NSColor.whiteColor;
        note.alignment = NSTextAlignmentCenter;
        note.lineBreakMode = NSLineBreakByTruncatingTail;
        NSView *bubble = [NSView new];
        bubble.wantsLayer = YES;
        bubble.layer.cornerRadius = 15;
        bubble.layer.backgroundColor = [NSColor colorWithWhite:0.13 alpha:0.97].CGColor;
        CGFloat width = MIN(420,note.intrinsicContentSize.width+36);
        bubble.frame = NSMakeRect((500-width)/2,14,width,34);
        note.frame = NSMakeRect(12,8,width-24,18);
        [bubble addSubview:note];
        [self.window.contentView addSubview:bubble];
        self.toast = bubble;
        if (!NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion) {
            bubble.alphaValue = 0;
            [NSAnimationContext runAnimationGroup:^(NSAnimationContext *ctx) {
                ctx.duration = 0.16;
                bubble.animator.alphaValue = 1;
            } completionHandler:nil];
        }
        NSAccessibilityPostNotification(note,NSAccessibilityValueChangedNotification);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,2*NSEC_PER_SEC),dispatch_get_main_queue(),^{
            [bubble removeFromSuperview];
            if (self.toast == bubble) self.toast = nil;
        });
    }
    self.event = key.intValue;
    [self wake];
}
- (void)tabView:(NSTabView *)tabs didSelectTabViewItem:(NSTabViewItem *)item {
    self.event = (int32_t)((MerTabs *)tabs).handle;
    [self wake];
}
- (void)windowWillClose:(NSNotification *)notification {
    self.closed = YES;
    self.event = 0;
    [self wake];
}
@end

static MerWindow *app;
static int32_t serial;
static NSString *string(const char *s) {
    return s ? [NSString stringWithUTF8String:s] : nil;
}

uint32_t mer_version(void) { return 1; }

int32_t mer_open(const char *title) {
    if (![NSThread isMainThread] || app || !title) return 0;
    @autoreleasepool {
        NSString *name = string(title);
        if (!name) return 0;
        [NSApplication sharedApplication];
        [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];
        app = [MerWindow new];
        app.actions = [NSMutableDictionary dictionary];
        app.panels = [NSMutableDictionary dictionary];
        app.files = [NSMutableDictionary dictionary];
        app.answers = [NSMutableDictionary dictionary];
        app.controls = [NSMutableDictionary dictionary];
        app.window = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, 460, 320)
            styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskMiniaturizable
            backing:NSBackingStoreBuffered defer:NO];
        app.window.releasedWhenClosed = NO;
        app.window.delegate = app;
        app.window.title = name;
        app.checks = [NSMutableIndexSet indexSet];
        app.window.titlebarAppearsTransparent = YES;
        app.stack = [NSStackView new];
        app.stack.orientation = NSUserInterfaceLayoutOrientationVertical;
        app.stack.alignment = NSLayoutAttributeLeading;
        app.stack.spacing = 10;
        app.stack.translatesAutoresizingMaskIntoConstraints = NO;
        app.window.contentView = [[MerSurface alloc] initWithFrame:app.window.contentView.bounds];
        app.scroll = [[NSScrollView alloc] initWithFrame:app.window.contentView.bounds];
        app.scroll.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        app.scroll.hasVerticalScroller = YES;
        app.scroll.drawsBackground = NO;
        app.scroll.scrollerStyle = NSScrollerStyleOverlay;
        [app.window.contentView addSubview:app.scroll];
        NSView *page = [[MerSurface alloc] initWithFrame:NSMakeRect(0,0,500,400)];
        app.scroll.documentView = page;
        [page addSubview:app.stack];
        [NSLayoutConstraint activateConstraints:@[
            [app.stack.leadingAnchor constraintEqualToAnchor:page.leadingAnchor constant:28],
            [app.stack.widthAnchor constraintEqualToConstant:444],
            [app.stack.topAnchor constraintEqualToAnchor:page.topAnchor constant:22]
        ]];
        return 1;
    }
}

static int32_t add(NSView *view) {
    if (!app || app.closed || serial == INT32_MAX) return 0;
    int32_t handle = ++serial;
    app.controls[@(handle)] = view;
    [(app.card ?: app.stack) addArrangedSubview:view];
    [view.widthAnchor constraintEqualToConstant:app.card ? 412 : 444].active = YES;
    return handle;
}

static int32_t textRow(const char *s, BOOL heading) {
    @autoreleasepool {
        NSString *value = string(s);
        if (!app || !value) return 0;
        NSTextField *label = [NSTextField wrappingLabelWithString:value];
        label.preferredMaxLayoutWidth = app.card ? 412 : 444;
        label.font = [NSFont systemFontOfSize:heading ? 26 : 14
                                       weight:heading ? NSFontWeightSemibold : NSFontWeightRegular];
        label.textColor = heading ? NSColor.labelColor : NSColor.secondaryLabelColor;
        return add(label);
    }
}
int32_t mer_heading(const char *s) { return textRow(s, YES); }
int32_t mer_label(const char *s) { return textRow(s, NO); }

static int32_t action(const char *s, BOOL check, BOOL on) {
    @autoreleasepool {
        NSString *value = string(s);
        if (!app || !value) return 0;
        NSButton *button;
        if (check) {
            button = [NSButton checkboxWithTitle:value target:app action:@selector(activate:)];
            button.state = on ? NSControlStateValueOn : NSControlStateValueOff;
            button.font = [NSFont systemFontOfSize:14];
        } else {
            button = [NSButton buttonWithTitle:value target:app action:@selector(activate:)];
            button.controlSize = NSControlSizeLarge;
            button.bezelColor = NSColor.controlAccentColor;
        }
        button.tag = add(button);
        if (check) [app.checks addIndex:button.tag];
        return (int32_t)button.tag;
    }
}
int32_t mer_button(const char *s) { return action(s, NO, NO); }
int32_t mer_check(const char *s, int32_t checked) { return action(s, YES, checked != 0); }

int32_t mer_progress(int32_t percent) {
    @autoreleasepool {
        if (!app || percent < 0 || percent > 100) return 0;
        NSProgressIndicator *bar = [NSProgressIndicator new];
        bar.indeterminate = NO;
        bar.minValue = 0;
        bar.maxValue = 100;
        bar.doubleValue = percent;
        return add(bar);
    }
}

int32_t mer_divider(void) {
    @autoreleasepool {
        if (!app) return 0;
        NSBox *line = [NSBox new];
        line.boxType = NSBoxSeparator;
        [line.heightAnchor constraintEqualToConstant:1].active = YES;
        return add(line);
    }
}

int32_t mer_checked(int32_t handle) {
    NSView *view = app.controls[@(handle)];
    return ([app.checks containsIndex:handle] || [view isKindOfClass:NSSwitch.class]) && mer_value(handle)==1;
}
int32_t mer_set_text(int32_t handle, const char *s) {
    @autoreleasepool {
        NSString *value = string(s);
        NSView *view = app.controls[@(handle)];
        if (!value) return 0;
        if ([view isKindOfClass:NSTokenField.class]) {
            NSArray *tokens = value.length ? [value componentsSeparatedByString:@"|"] : @[];
            if ([tokens containsObject:@""]) return 0;
            [(NSTokenField *)view setObjectValue:tokens];
            [(MerTags *)view setCommitted:tokens];
        } else if ([view isKindOfClass:NSTextField.class]) [(NSTextField *)view setStringValue:value];
        else if ([view isKindOfClass:NSButton.class] && ![view isKindOfClass:NSPopUpButton.class]) [(NSButton *)view setTitle:value];
        else return 0;
        return 1;
    }
}
int32_t mer_set_progress(int32_t handle, int32_t percent) {
    NSView *view = app.controls[@(handle)];
    if (![view isKindOfClass:NSProgressIndicator.class] || percent < 0 || percent > 100) return 0;
    [(NSProgressIndicator *)view setDoubleValue:percent];
    return 1;
}
int32_t mer_enable(int32_t handle, int32_t enabled) {
    NSView *view = app.controls[@(handle)];
    if ([view isKindOfClass:MerNav.class]) {
        MerNav *nav = (MerNav *)view;
        nav.disabled = !enabled;
        [nav refresh];
        return 1;
    }
    if ([view isKindOfClass:MerRadios.class]) {
        for (NSButton *radio in [(MerRadios *)view arrangedSubviews]) radio.enabled = enabled!=0;
        return 1;
    }
    if (![view isKindOfClass:NSControl.class]) return 0;
    if ([view isKindOfClass:NSTextField.class] && ![(NSTextField *)view isEditable]) return 0;
    [(NSControl *)view setEnabled:enabled != 0];
    return 1;
}

int32_t mer_next(void) {
    @autoreleasepool {
        if (!app || app.closed) return 0;
        [app.window.contentView layoutSubtreeIfNeeded];
        CGFloat height = ceil(app.stack.fittingSize.height) + 50;
        if (app.hasOverlay) height = MAX(height,310);
        CGFloat limit = MAX(200, NSScreen.mainScreen.visibleFrame.size.height - 100);
        [app.scroll.documentView setFrameSize:NSMakeSize(500,height)];
        [app.window setContentSize:NSMakeSize(500, MIN(height,limit))];
        [app.window.contentView layoutSubtreeIfNeeded];
        if (!app.window.visible) {
            [app.window center];
            [app.window makeKeyAndOrderFront:nil];
            [NSApp activate];
        }
        app.event = 0;
        app.waiting = YES;
        [NSApp run];
        app.waiting = NO;
        return app.event;
    }
}

void mer_close(void) {
    @autoreleasepool {
        if (!app.closed) [app.window close];
        app = nil;
    }
}

int32_t mer_theme(int32_t mode) {
    if (!app || mode < 0 || mode > 2) return 0;
    app.window.appearance = mode == 0 ? nil : [NSAppearance appearanceNamed:
        mode == 1 ? NSAppearanceNameAqua : NSAppearanceNameDarkAqua];
    [app.window.contentView setNeedsDisplay:YES];
    return 1;
}

int32_t mer_section(const char *s) {
    @autoreleasepool {
        NSString *title = string(s);
        if (!app || !title) return 0;
        NSTextField *label = [NSTextField labelWithString:title];
        label.font = [NSFont systemFontOfSize:14 weight:NSFontWeightSemibold];
        NSStackView *target = app.card ?: app.stack;
        NSView *last = target.arrangedSubviews.lastObject;
        if (last) [target setCustomSpacing:22 afterView:last];
        return add(label);
    }
}

static int32_t bindControl(NSControl *control, const char *title) {
    if (!app || app.closed) return 0;
    int32_t handle;
    if (title) {
        NSString *value = string(title);
        if (!value) return 0;
        MerRow *row = [MerRow new];
        NSTextField *label = [NSTextField labelWithString:value];
        label.font = [NSFont systemFontOfSize:14];
        label.translatesAutoresizingMaskIntoConstraints = NO;
        control.translatesAutoresizingMaskIntoConstraints = NO;
        control.accessibilityLabel = value;
        [row addSubview:label];
        [row addSubview:control];
        [NSLayoutConstraint activateConstraints:@[
            [row.heightAnchor constraintEqualToConstant:48],
            [label.leadingAnchor constraintEqualToAnchor:row.leadingAnchor constant:14],
            [label.centerYAnchor constraintEqualToAnchor:row.centerYAnchor],
            [label.trailingAnchor constraintLessThanOrEqualToAnchor:control.leadingAnchor constant:-10],
            [control.trailingAnchor constraintEqualToAnchor:row.trailingAnchor constant:-14],
            [control.centerYAnchor constraintEqualToAnchor:row.centerYAnchor]
        ]];
        handle = add(row);
        app.controls[@(handle)] = control;
    } else handle = add(control);
    control.tag = handle;
    control.target = app;
    control.action = @selector(activate:);
    return handle;
}

int32_t mer_secondary(const char *title) {
    @autoreleasepool {
        NSString *s = string(title);
        if (!app || !s) return 0;
        NSButton *button = [NSButton buttonWithTitle:s target:app action:@selector(activate:)];
        button.controlSize = NSControlSizeLarge;
        return bindControl(button,NULL);
    }
}

static int32_t field(const char *placeholder, Class type) {
    @autoreleasepool {
        NSString *s = string(placeholder);
        if (!app || !s) return 0;
        NSTextField *input = [[type alloc] initWithFrame:NSZeroRect];
        input.placeholderString = s;
        input.accessibilityLabel = s;
        input.bezelStyle = NSTextFieldRoundedBezel;
        input.controlSize = NSControlSizeLarge;
        input.font = [NSFont systemFontOfSize:14];
        input.cell.sendsActionOnEndEditing = NO;
        return bindControl(input,NULL);
    }
}
int32_t mer_input(const char *s) { return field(s,NSTextField.class); }
int32_t mer_password(const char *s) { return field(s,NSSecureTextField.class); }
int32_t mer_search(const char *s) { return field(s,NSSearchField.class); }

int32_t mer_toggle(const char *title, int32_t on) {
    @autoreleasepool {
        if (!app || !title) return 0;
        NSSwitch *toggle = [NSSwitch new];
        toggle.state = on ? NSControlStateValueOn : NSControlStateValueOff;
        return bindControl(toggle,title);
    }
}

int32_t mer_slider(const char *title,int32_t percent) {
    @autoreleasepool {
        if (!app || !title || percent < 0 || percent > 100) return 0;
        NSSlider *slider = [NSSlider sliderWithValue:percent minValue:0 maxValue:100
                                              target:app action:@selector(activate:)];
        slider.continuous = NO;
        [slider.widthAnchor constraintEqualToConstant:188].active = YES;
        return bindControl(slider,title);
    }
}

static NSArray<NSString *> *options(const char *items,int32_t index) {
    NSArray *list = [string(items) componentsSeparatedByString:@"|"];
    if (!app || index < 0 || index >= (NSInteger)list.count || [list containsObject:@""]) return nil;
    return list;
}
int32_t mer_select(const char *title,const char *items,int32_t index) {
    @autoreleasepool {
        NSArray *list = options(items,index);
        if (!list || !title) return 0;
        NSPopUpButton *menu = [[NSPopUpButton alloc] initWithFrame:NSZeroRect pullsDown:NO];
        for (NSString *item in list) [menu.menu addItemWithTitle:item action:nil keyEquivalent:@""];
        [menu selectItemAtIndex:index];
        menu.controlSize = NSControlSizeRegular;
        [menu.widthAnchor constraintEqualToConstant:170].active = YES;
        return bindControl(menu,title);
    }
}
int32_t mer_segments(const char *items,int32_t index) {
    @autoreleasepool {
        NSArray *list = options(items,index);
        if (!list) return 0;
        NSSegmentedControl *tabs = [NSSegmentedControl segmentedControlWithLabels:list
            trackingMode:NSSegmentSwitchTrackingSelectOne target:app action:@selector(activate:)];
        tabs.segmentDistribution = NSSegmentDistributionFillEqually;
        tabs.controlSize = NSControlSizeLarge;
        tabs.selectedSegment = index;
        return bindControl(tabs,NULL);
    }
}

static NSColor *rgbColor(int32_t rgb) {
    return [NSColor colorWithSRGBRed:(rgb>>16)/255.0 green:((rgb>>8)&255)/255.0 blue:(rgb&255)/255.0 alpha:1];
}

int32_t mer_value(int32_t handle) {
    NSView *v = app.controls[@(handle)];
    if ([v isKindOfClass:MerMedia.class]) return [(MerMedia *)v current];
    if ([v isKindOfClass:MerNav.class]) return [(MerNav *)v current];
    if ([v isKindOfClass:MerLoading.class]) return !v.hidden;
    if ([v isKindOfClass:NSColorWell.class]) {
        NSColor *color = [[(NSColorWell *)v color] colorUsingColorSpace:NSColorSpace.sRGBColorSpace];
        if (!color) return -1;
        return ((int32_t)round(color.redComponent*255)<<16) |
               ((int32_t)round(color.greenComponent*255)<<8) | (int32_t)round(color.blueComponent*255);
    }
    if ([v isKindOfClass:MerStepper.class]) return [(MerStepper *)v intValue];
    if ([v isKindOfClass:MerSplit.class]) return [(MerSplit *)v percent];
    if ([v isKindOfClass:MerRadios.class]) {
        for (NSButton *radio in [(MerRadios *)v arrangedSubviews]) if (radio.state) return (int32_t)radio.tag;
        return -1;
    }
    if ([v isKindOfClass:MerTree.class]) {
        MerTree *tree = (MerTree *)v;
        return tree.selectedRow<0 ? -1 : (int32_t)[tree.paths indexOfObject:[tree itemAtRow:tree.selectedRow]];
    }
    if ([v isKindOfClass:NSDatePicker.class]) {
        NSDatePicker *picker = (NSDatePicker *)v;
        if (picker.datePickerElements == NSDatePickerElementFlagHourMinute)
            return (int32_t)(picker.dateValue.timeIntervalSinceReferenceDate/60)%1440;
        NSDateComponents *parts = [picker.calendar components:NSCalendarUnitYear|NSCalendarUnitMonth|NSCalendarUnitDay
                                                     fromDate:picker.dateValue];
        return (int32_t)(parts.year*10000 + parts.month*100 + parts.day);
    }
    if (app.answers[@(handle)]) return [app.answers[@(handle)] intValue];
    if ([v isKindOfClass:NSComboBox.class]) {
        NSComboBox *box = (NSComboBox *)v;
        NSInteger index = [box indexOfItemWithObjectValue:box.stringValue];
        return index==NSNotFound ? -1 : (int32_t)index;
    }
    if ([v isKindOfClass:MerList.class]) {
        MerList *list = (MerList *)v;
        if (list.order && list.selectedRow>=0) return list.order[list.selectedRow].intValue;
        return (int32_t)list.selectedRow;
    }
    if ([v isKindOfClass:NSTabView.class]) {
        NSTabView *tabs = (NSTabView *)v;
        return (int32_t)[tabs indexOfTabViewItem:tabs.selectedTabViewItem];
    }
    if ([v isKindOfClass:NSSwitch.class]) return (int32_t)[(NSSwitch *)v state];
    if ([app.checks containsIndex:handle]) return (int32_t)[(NSButton *)v state];
    if ([v isKindOfClass:NSPopUpButton.class]) return (int32_t)[(NSPopUpButton *)v indexOfSelectedItem];
    if ([v isKindOfClass:NSSegmentedControl.class]) return (int32_t)[(NSSegmentedControl *)v selectedSegment];
    if ([v isKindOfClass:NSSlider.class]) return (int32_t)round([(NSSlider *)v doubleValue]);
    if ([v isKindOfClass:NSProgressIndicator.class]) return (int32_t)[(NSProgressIndicator *)v doubleValue];
    return -1;
}
int32_t mer_set_value(int32_t handle,int32_t value) {
    NSView *v = app.controls[@(handle)];
    if (!v || value < 0 || app.answers[@(handle)]) return 0;
    if ([v isKindOfClass:MerMedia.class]) return [(MerMedia *)v displayValue:value];
    if ([v isKindOfClass:MerNav.class]) {
        MerNav *nav = (MerNav *)v;
        if (nav.caption ? (value<1 || value>nav.count) : value>=nav.count) return 0;
        nav.current = value;
        [nav refresh];
        return 1;
    }
    if ([v isKindOfClass:MerLoading.class]) {
        if (value>1) return 0;
        [(MerLoading *)v showLoading:value];
        return 1;
    }
    if ([v isKindOfClass:NSColorWell.class]) {
        if (value>0xffffff) return 0;
        [(NSColorWell *)v setColor:rgbColor(value)];
        return 1;
    }
    if ([v isKindOfClass:MerStepper.class]) {
        MerStepper *step = (MerStepper *)v;
        if (value<step.minValue || value>step.maxValue) return 0;
        step.integerValue = step.readout.integerValue = value;
        return 1;
    }
    if ([v isKindOfClass:MerSplit.class]) {
        if (value<15 || value>85) return 0;
        MerSplit *split = (MerSplit *)v;
        split.percent = value;
        [split setPosition:(split.bounds.size.width-split.dividerThickness)*value/100 ofDividerAtIndex:0];
        return 1;
    }
    if ([v isKindOfClass:MerRadios.class]) {
        NSArray *buttons = [(MerRadios *)v arrangedSubviews];
        if (value>=(NSInteger)buttons.count) return 0;
        for (NSButton *button in buttons) button.state = button.tag==value;
        return 1;
    }
    if ([v isKindOfClass:MerTree.class]) {
        MerTree *tree = (MerTree *)v;
        if (value>=(NSInteger)tree.paths.count) return 0;
        [tree selectPath:value];
        return 1;
    }
    if ([v isKindOfClass:NSDatePicker.class]) {
        if ([(NSDatePicker *)v datePickerElements] == NSDatePickerElementFlagHourMinute) {
            if (value>=1440) return 0;
            [(NSDatePicker *)v setDateValue:[NSDate dateWithTimeIntervalSinceReferenceDate:value*60]];
            return 1;
        }
        NSDate *date = parseDate(value);
        if (!date) return 0;
        [(NSDatePicker *)v setDateValue:date];
        return 1;
    }
    if ([app.panels[@(handle)] isKindOfClass:NSTextField.class] && value <= 1)
        [app.panels[@(handle)] setHidden:!value];
    if ([v isKindOfClass:NSComboBox.class]) {
        NSComboBox *box = (NSComboBox *)v;
        if (value>=box.numberOfItems) return 0;
        [box selectItemAtIndex:value];
        box.stringValue = [box itemObjectValueAtIndex:value];
        return 1;
    }
    if ([v isKindOfClass:MerList.class]) {
        MerList *list = (MerList *)v;
        if (value >= list.numberOfRows) return 0;
        if (list.order) value = (int32_t)[list.order indexOfObject:@(value)];
        list.silent = YES;
        [list selectRowIndexes:[NSIndexSet indexSetWithIndex:value] byExtendingSelection:NO];
        [list scrollRowToVisible:value];
        list.silent = NO;
        return 1;
    }
    if ([v isKindOfClass:NSTabView.class]) {
        NSTabView *tabs = (NSTabView *)v;
        if (value >= tabs.numberOfTabViewItems) return 0;
        tabs.delegate = nil;
        [tabs selectTabViewItemAtIndex:value];
        tabs.delegate = app;
        return 1;
    }
    if ([v isKindOfClass:NSSwitch.class] && value <= 1) [(NSSwitch *)v setState:value];
    else if ([app.checks containsIndex:handle] && value <= 1) [(NSButton *)v setState:value];
    else if ([v isKindOfClass:NSPopUpButton.class] && value < [(NSPopUpButton *)v numberOfItems])
        [(NSPopUpButton *)v selectItemAtIndex:value];
    else if ([v isKindOfClass:NSSegmentedControl.class] && value < [(NSSegmentedControl *)v segmentCount])
        [(NSSegmentedControl *)v setSelectedSegment:value];
    else if ([v isKindOfClass:NSSlider.class] && value <= 100) [(NSSlider *)v setDoubleValue:value];
    else return mer_set_progress(handle,value);
    return 1;
}
int32_t mer_read(int32_t handle,char *buffer,size_t capacity) {
    @autoreleasepool {
        NSTextField *input = (NSTextField *)app.controls[@(handle)];
        NSString *text = app.files[@(handle)];
        if ([input isKindOfClass:NSTokenField.class])
            text = [[(NSTokenField *)input objectValue] componentsJoinedByString:@"|"];
        if (!text && [input isKindOfClass:NSTextField.class] && input.editable) text = input.stringValue;
        if (!text) return -1;
        const char *bytes = text.UTF8String;
        size_t size = strlen(bytes);
        if (size > INT32_MAX) return -1;
        if (buffer && capacity > size) memcpy(buffer,bytes,size+1);
        return (int32_t)size;
    }
}

static NSColor *toneColor(int32_t tone) {
    switch (tone) {
        case 0: return NSColor.systemBlueColor;
        case 1: return NSColor.systemGreenColor;
        case 2: return NSColor.systemOrangeColor;
        case 3: return NSColor.systemRedColor;
        default: return nil;
    }
}

static NSTextField *displayText(NSString *value, CGFloat size, BOOL strong) {
    NSTextField *label = [NSTextField wrappingLabelWithString:value];
    label.font = [NSFont systemFontOfSize:size weight:strong ? NSFontWeightSemibold : NSFontWeightRegular];
    label.textColor = strong ? NSColor.labelColor : NSColor.secondaryLabelColor;
    label.preferredMaxLayoutWidth = app.card ? 380 : 412;
    return label;
}

static NSStackView *column(MerRow *surface, CGFloat padding) {
    NSStackView *box = [NSStackView new];
    box.orientation = NSUserInterfaceLayoutOrientationVertical;
    box.alignment = NSLayoutAttributeLeading;
    box.spacing = 5;
    box.translatesAutoresizingMaskIntoConstraints = NO;
    [surface addSubview:box];
    [NSLayoutConstraint activateConstraints:@[
        [box.leadingAnchor constraintEqualToAnchor:surface.leadingAnchor constant:padding],
        [box.trailingAnchor constraintEqualToAnchor:surface.trailingAnchor constant:-padding],
        [box.topAnchor constraintEqualToAnchor:surface.topAnchor constant:padding],
        [box.bottomAnchor constraintEqualToAnchor:surface.bottomAnchor constant:-padding]
    ]];
    surface.radius = 14;
    return box;
}

int32_t mer_card(const char *title,const char *subtitle,int32_t style) {
    @autoreleasepool {
        if (!app || app.card || !string(title) || !string(subtitle) || style < 0 || style > 2) return 0;
        MerRow *surface = [MerRow new];
        surface.variant = style;
        if (style == 1) surface.tint = NSColor.systemBlueColor;
        NSStackView *box = column(surface,16);
        [box addArrangedSubview:displayText(string(title),17,YES)];
        if (*subtitle) [box addArrangedSubview:displayText(string(subtitle),13,NO)];
        [box setCustomSpacing:13 afterView:box.arrangedSubviews.lastObject];
        box.spacing = 9;
        int32_t handle = add(surface);
        if (handle) app.card = box;
        return handle;
    }
}
int32_t mer_end_card(void) {
    if (!app.card) return 0;
    app.card = nil;
    return 1;
}

int32_t mer_banner(const char *title,const char *message,int32_t tone) {
    @autoreleasepool {
        if (!app || !string(title) || !string(message) || !toneColor(tone)) return 0;
        MerRow *surface = [MerRow new];
        surface.tint = toneColor(tone);
        NSStackView *box = column(surface,14);
        [box addArrangedSubview:displayText(string(title),15,YES)];
        [box addArrangedSubview:displayText(string(message),13,NO)];
        return add(surface);
    }
}

int32_t mer_badge(const char *text,int32_t tone) {
    @autoreleasepool {
        if (!app || !string(text) || !toneColor(tone)) return 0;
        MerRow *pill = [MerRow new];
        pill.tint = toneColor(tone);
        NSStackView *box = column(pill,5);
        NSTextField *label = displayText(string(text),12,YES);
        label.alignment = NSTextAlignmentCenter;
        [label.widthAnchor constraintEqualToConstant:MIN(382,ceil(label.intrinsicContentSize.width)+12)].active = YES;
        [box addArrangedSubview:label];
        pill.radius = 12;
        NSStackView *line = [NSStackView stackViewWithViews:@[pill,[NSView new]]];
        return add(line);
    }
}

int32_t mer_stat(const char *title,const char *amount,const char *detail) {
    @autoreleasepool {
        if (!app || !string(title) || !string(amount) || !string(detail)) return 0;
        MerRow *surface = [MerRow new];
        NSStackView *box = column(surface,16);
        [box addArrangedSubview:displayText(string(title),13,NO)];
        [box addArrangedSubview:displayText(string(amount),28,YES)];
        [box addArrangedSubview:displayText(string(detail),13,NO)];
        return add(surface);
    }
}

int32_t mer_profile(const char *initials,const char *name,const char *detail) {
    @autoreleasepool {
        if (!app || !string(initials) || !string(name) || !string(detail)) return 0;
        MerRow *avatar = [MerRow new];
        avatar.radius = 21;
        avatar.tint = NSColor.systemIndigoColor;
        [avatar.widthAnchor constraintEqualToConstant:42].active = YES;
        [avatar.heightAnchor constraintEqualToConstant:42].active = YES;
        NSTextField *letters = [NSTextField labelWithString:string(initials)];
        letters.font = [NSFont systemFontOfSize:15 weight:NSFontWeightSemibold];
        letters.translatesAutoresizingMaskIntoConstraints = NO;
        [avatar addSubview:letters];
        [letters.centerXAnchor constraintEqualToAnchor:avatar.centerXAnchor].active = YES;
        [letters.centerYAnchor constraintEqualToAnchor:avatar.centerYAnchor].active = YES;
        NSStackView *info = [NSStackView stackViewWithViews:@[
            displayText(string(name),15,YES), displayText(string(detail),13,NO)]];
        info.orientation = NSUserInterfaceLayoutOrientationVertical;
        info.alignment = NSLayoutAttributeLeading;
        info.spacing = 2;
        NSStackView *line = [NSStackView stackViewWithViews:@[avatar,info]];
        line.spacing = 12;
        return add(line);
    }
}

int32_t mer_detail(const char *title,const char *content) {
    @autoreleasepool {
        if (!app || !string(title) || !string(content)) return 0;
        NSTextField *value = displayText(string(content),13,YES);
        value.alignment = NSTextAlignmentRight;
        NSStackView *line = [NSStackView stackViewWithViews:@[displayText(string(title),13,NO),[NSView new],value]];
        return add(line);
    }
}

int32_t mer_modal(const char *trigger,const char *title,const char *message,const char *confirm) {
    @autoreleasepool {
        if (!string(title) || !string(message) || !string(confirm)) return 0;
        int32_t key = mer_button(trigger);
        if (key) app.actions[@(key)] = @[string(title),string(message),string(confirm)];
        return key;
    }
}
int32_t mer_toast(const char *trigger,const char *message) {
    @autoreleasepool {
        if (!string(message)) return 0;
        int32_t key = mer_button(trigger);
        if (key) app.actions[@(key)] = @[string(message)];
        return key;
    }
}
int32_t mer_tooltip(int32_t handle,const char *message) {
    @autoreleasepool {
        NSView *view = app.controls[@(handle)];
        if (!view || !string(message)) return 0;
        view.toolTip = string(message);
        return 1;
    }
}
int32_t mer_tabs(const char *items,const char *pages,int32_t index) {
    @autoreleasepool {
        NSArray *labels = options(items,index), *contents = options(pages,index);
        if (!labels || labels.count != contents.count) return 0;
        MerTabs *tabs = [MerTabs new];
        for (NSUInteger i=0;i<labels.count;i++) {
            NSTabViewItem *item = [NSTabViewItem new];
            item.label = labels[i];
            NSTextField *body = [NSTextField wrappingLabelWithString:contents[i]];
            body.alignment = NSTextAlignmentCenter;
            item.view = body;
            [tabs addTabViewItem:item];
        }
        [tabs.heightAnchor constraintEqualToConstant:112].active = YES;
        [tabs selectTabViewItemAtIndex:index];
        tabs.handle = add(tabs);
        tabs.delegate = app;
        return (int32_t)tabs.handle;
    }
}

@implementation MerList
- (NSInteger)numberOfRowsInTableView:(NSTableView *)table { return self.rows.count; }
- (NSView *)tableView:(NSTableView *)table viewForTableColumn:(NSTableColumn *)column row:(NSInteger)row {
    if (self.timeline) {
        NSString *mark = row<self.selectedRow ? @"✓" : (row==self.selectedRow ? @"●" : @"○");
        return [NSTextField labelWithString:[NSString stringWithFormat:@"%@   %@",mark,self.rows[row][0]]];
    }
    if (self.order) row = self.order[row].integerValue;
    return [NSTextField labelWithString:self.rows[row][[(NSString *)column.identifier integerValue]]];
}
- (void)tableView:(NSTableView *)table sortDescriptorsDidChange:(NSArray *)old {
    NSSortDescriptor *sort = table.sortDescriptors.firstObject;
    if (!self.order || !sort) return;
    NSInteger column = sort.key.integerValue;
    int32_t selected = mer_value((int32_t)self.tag);
    self.silent = YES;
    self.order = [self.order sortedArrayUsingComparator:^NSComparisonResult(NSNumber *a,NSNumber *b) {
        NSString *left = self.rows[a.integerValue][column];
        NSString *right = self.rows[b.integerValue][column];
        NSComparisonResult order = [left localizedStandardCompare:right];
        if (order==NSOrderedSame) return [a compare:b];
        return sort.ascending ? order : (NSComparisonResult)-order;
    }];
    [table reloadData];
    mer_set_value((int32_t)self.tag,selected);
    self.silent = NO;
}
- (void)tableViewSelectionDidChange:(NSNotification *)notification {
    if (self.selectedRow < 0) return;
    if (self.timeline) {
        for (NSInteger i=0;i<self.numberOfRows;i++) {
            NSTextField *cell = [self viewAtColumn:0 row:i makeIfNecessary:NO];
            if (!cell) continue;
            NSString *mark = i<self.selectedRow ? @"✓" : (i==self.selectedRow ? @"●" : @"○");
            cell.stringValue = [NSString stringWithFormat:@"%@   %@",mark,self.rows[i][0]];
        }
    }
    if (self.pages) self.detail.stringValue = self.pages[self.selectedRow];
    if (!self.silent && self.tag > 0) [app activate:self];
}
@end

static int32_t listView(NSArray *headers,NSArray *rows,NSArray *pages,int32_t index) {
    if (!app || index<0 || index>=(NSInteger)rows.count) return 0;
    MerList *list = [MerList new];
    list.rows = rows;
    list.pages = pages;
    list.style = pages ? NSTableViewStyleSourceList : NSTableViewStyleInset;
    list.rowHeight = 29;
    list.allowsEmptySelection = NO;
    list.usesAlternatingRowBackgroundColors = !pages;
    if (pages) list.headerView = nil;
    for (NSUInteger i=0;i<headers.count;i++) {
        NSTableColumn *column = [[NSTableColumn alloc] initWithIdentifier:[@(i) stringValue]];
        column.title = headers[i];
        column.width = (pages ? 124 : (app.card ? 380 : 412))/headers.count;
        [list addTableColumn:column];
    }
    list.dataSource = list;
    list.delegate = list;
    NSScrollView *scroll = [NSScrollView new];
    scroll.hasVerticalScroller = YES;
    scroll.hasHorizontalScroller = YES;
    scroll.documentView = list;
    scroll.wantsLayer = YES;
    scroll.layer.cornerRadius = 9;
    scroll.layer.masksToBounds = YES;
    [scroll.heightAnchor constraintEqualToConstant:MIN(230,rows.count*32+36)].active = YES;
    NSView *root = scroll;
    if (pages) {
        list.detail = [NSTextField wrappingLabelWithString:pages[index]];
        [scroll.widthAnchor constraintEqualToConstant:148].active = YES;
        NSStackView *stack = [NSStackView stackViewWithViews:@[scroll,list.detail]];
        stack.spacing = 18;
        root = stack;
    }
    int32_t key = add(root);
    if (!key) return 0;
    app.controls[@(key)] = list;
    list.tag = key;
    [list reloadData];
    mer_set_value(key,index);
    return key;
}
int32_t mer_sidebar(const char *items,const char *pages,int32_t index) {
    @autoreleasepool {
        NSArray *labels = options(items,index), *contents = options(pages,index);
        if (!labels || labels.count != contents.count) return 0;
        NSMutableArray *rows = [NSMutableArray array];
        for (NSString *label in labels) [rows addObject:@[label]];
        return listView(@[@"Pages"],rows,contents,index);
    }
}
int32_t mer_table(const char *headers,const char *rows,int32_t index) {
    @autoreleasepool {
        NSArray *titles = options(headers,0);
        if (!titles) return 0;
        NSMutableArray *data = [NSMutableArray array];
        for (NSString *line in [string(rows) componentsSeparatedByString:@"\n"]) {
            NSArray *cells = [line componentsSeparatedByString:@"|"];
            if (!line.length || cells.count != titles.count) return 0;
            [data addObject:cells];
        }
        return listView(titles,data,nil,index);
    }
}

static int32_t dateControl(const char *title,int32_t value) {
    @autoreleasepool {
        NSDate *date = parseDate(value);
        if (!app || !date) return 0;
        NSDatePicker *picker = [NSDatePicker new];
        picker.calendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
        picker.datePickerStyle = title ? NSDatePickerStyleTextFieldAndStepper : NSDatePickerStyleClockAndCalendar;
        picker.datePickerElements = NSDatePickerElementFlagYearMonthDay;
        picker.minDate = parseDate(19000101);
        picker.maxDate = parseDate(99991231);
        picker.dateValue = date;
        return bindControl(picker,title);
    }
}
int32_t mer_date_picker(const char *title,int32_t date) { return title ? dateControl(title,date) : 0; }
int32_t mer_calendar(int32_t date) { return dateControl(NULL,date); }

int32_t mer_context_menu(const char *trigger,const char *items) {
    @autoreleasepool {
        NSArray *labels = options(items,0);
        if (!labels) return 0;
        int32_t key = mer_secondary(trigger);
        if (!key) return 0;
        NSButton *button = (NSButton *)app.controls[@(key)];
        button.action = @selector(openMenu:);
        NSMenu *menu = [NSMenu new];
        for (NSString *label in labels) {
            NSMenuItem *item = [menu addItemWithTitle:label action:@selector(choose:) keyEquivalent:@""];
            item.target = app;
            item.representedObject = @(key);
            item.tag = menu.numberOfItems-1;
        }
        button.menu = menu;
        app.answers[@(key)] = @(-1);
        return key;
    }
}
int32_t mer_popover(const char *trigger,const char *title,const char *message) {
    @autoreleasepool {
        if (!string(title) || !string(message)) return 0;
        int32_t key = mer_secondary(trigger);
        if (!key) return 0;
        NSTextField *heading = [NSTextField labelWithString:string(title)];
        heading.font = [NSFont boldSystemFontOfSize:14];
        NSTextField *body = [NSTextField wrappingLabelWithString:string(message)];
        body.preferredMaxLayoutWidth = 232;
        NSStackView *stack = [NSStackView stackViewWithViews:@[heading,body]];
        stack.orientation = NSUserInterfaceLayoutOrientationVertical;
        stack.alignment = NSLayoutAttributeLeading;
        stack.edgeInsets = NSEdgeInsetsMake(16,18,16,18);
        stack.frame = (NSRect){NSZeroPoint,stack.fittingSize};
        NSPopover *pop = [NSPopover new];
        pop.behavior = NSPopoverBehaviorTransient;
        pop.contentViewController = [NSViewController new];
        pop.contentViewController.view = stack;
        app.panels[@(key)] = pop;
        return key;
    }
}
int32_t mer_toolbar(const char *items) {
    @autoreleasepool {
        NSArray *labels = options(items,0);
        if (!labels) return 0;
        NSSegmentedControl *bar = [NSSegmentedControl segmentedControlWithLabels:labels
            trackingMode:NSSegmentSwitchTrackingSelectOne target:app action:@selector(activate:)];
        bar.segmentStyle = NSSegmentStyleSeparated;
        bar.segmentDistribution = NSSegmentDistributionFillEqually;
        bar.controlSize = NSControlSizeLarge;
        int32_t key = bindControl(bar,NULL);
        if (key) app.answers[@(key)] = @(-1);
        return key;
    }
}
int32_t mer_accordion(const char *title,const char *message,int32_t expanded) {
    @autoreleasepool {
        if (!app || !string(title) || !string(message) || expanded<0 || expanded>1) return 0;
        NSButton *button = [NSButton buttonWithTitle:string(title) target:app action:@selector(activate:)];
        button.bezelStyle = NSBezelStyleDisclosure;
        [button setButtonType:NSButtonTypePushOnPushOff];
        button.state = expanded;
        button.accessibilityLabel = string(title);
        NSStackView *header = [NSStackView stackViewWithViews:@[button,[NSTextField labelWithString:string(title)]]];
        NSTextField *body = [NSTextField wrappingLabelWithString:string(message)];
        body.preferredMaxLayoutWidth = 370;
        body.textColor = NSColor.secondaryLabelColor;
        NSStackView *stack = [NSStackView stackViewWithViews:@[header,body]];
        stack.orientation = NSUserInterfaceLayoutOrientationVertical;
        stack.alignment = NSLayoutAttributeLeading;
        body.hidden = !expanded;
        int32_t key = add(stack);
        if (!key) return 0;
        button.tag = key;
        app.controls[@(key)] = button;
        app.panels[@(key)] = body;
        [app.checks addIndex:key];
        return key;
    }
}

int32_t mer_color_picker(const char *title,int32_t rgb) {
    @autoreleasepool {
        if (!app || !title || rgb<0 || rgb>0xffffff) return 0;
        NSColorWell *well = [NSColorWell new];
        well.colorWellStyle = NSColorWellStyleExpanded;
        well.color = rgbColor(rgb);
        [well.widthAnchor constraintEqualToConstant:62].active = YES;
        [well.heightAnchor constraintEqualToConstant:26].active = YES;
        return bindControl(well,title);
    }
}
int32_t mer_time_picker(const char *title,int32_t minutes) {
    @autoreleasepool {
        if (!app || !title || minutes<0 || minutes>=1440) return 0;
        NSDatePicker *picker = [NSDatePicker new];
        picker.datePickerStyle = NSDatePickerStyleTextFieldAndStepper;
        picker.datePickerElements = NSDatePickerElementFlagHourMinute;
        picker.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
        picker.dateValue = [NSDate dateWithTimeIntervalSinceReferenceDate:minutes*60];
        return bindControl(picker,title);
    }
}
int32_t mer_stepper(const char *title,int32_t minimum,int32_t maximum,int32_t value) {
    @autoreleasepool {
        if (!app || !string(title) || minimum<0 || value<minimum || value>maximum) return 0;
        MerStepper *step = [MerStepper new];
        step.minValue = minimum;
        step.maxValue = maximum;
        step.valueWraps = NO;
        step.readout = [NSTextField labelWithString:@""];
        step.readout.font = [NSFont monospacedDigitSystemFontOfSize:14 weight:NSFontWeightMedium];
        step.accessibilityLabel = string(title);
        NSStackView *line = [NSStackView stackViewWithViews:@[[NSTextField labelWithString:string(title)],
            [NSView new],step.readout,step]];
        int32_t key = add(line);
        if (!key) return 0;
        app.controls[@(key)] = step;
        step.tag = key;
        step.target = app;
        step.action = @selector(activate:);
        mer_set_value(key,value);
        return key;
    }
}
@implementation MerRadios
- (void)chooseRadio:(NSButton *)sender {
    mer_set_value(self.handle,(int32_t)sender.tag);
    app.event = self.handle;
    [app wake];
}
@end
int32_t mer_radio_group(const char *items,int32_t index) {
    @autoreleasepool {
        NSArray *labels = options(items,index);
        if (!labels) return 0;
        MerRadios *group = [MerRadios new];
        group.orientation = NSUserInterfaceLayoutOrientationVertical;
        group.alignment = NSLayoutAttributeLeading;
        for (NSString *label in labels) {
            NSButton *radio = [NSButton radioButtonWithTitle:label target:group action:@selector(chooseRadio:)];
            radio.tag = group.arrangedSubviews.count;
            [group addArrangedSubview:radio];
        }
        group.handle = add(group);
        mer_set_value(group.handle,index);
        return group.handle;
    }
}
@implementation MerTree
- (NSInteger)outlineView:(NSOutlineView *)view numberOfChildrenOfItem:(id)item {
    return self.children[item ?: @""].count;
}
- (id)outlineView:(NSOutlineView *)view child:(NSInteger)child ofItem:(id)item {
    return self.children[item ?: @""][child];
}
- (BOOL)outlineView:(NSOutlineView *)view isItemExpandable:(id)item {
    return self.children[item].count>0;
}
- (NSView *)outlineView:(NSOutlineView *)view viewForTableColumn:(NSTableColumn *)column item:(id)item {
    return [NSTextField labelWithString:[item lastPathComponent]];
}
- (void)outlineViewSelectionDidChange:(NSNotification *)notification {
    if (!self.silent && self.selectedRow>=0) [app activate:self];
}
- (void)selectPath:(NSInteger)index {
    self.silent = YES;
    NSString *path = self.paths[index];
    NSUInteger length = 0;
    for (NSString *part in [path componentsSeparatedByString:@"/"]) {
        length += part.length;
        if (length<path.length) [self expandItem:self.paths[[self.paths indexOfObject:[path substringToIndex:length]]]];
        length++;
    }
    NSInteger row = [self rowForItem:path];
    if (row>=0) {
        [self selectRowIndexes:[NSIndexSet indexSetWithIndex:row] byExtendingSelection:NO];
        [self scrollRowToVisible:row];
    }
    self.silent = NO;
}
@end
int32_t mer_tree_view(const char *paths,int32_t index) {
    @autoreleasepool {
        NSArray *list = options(paths,index);
        if (!list) return 0;
        MerTree *tree = [MerTree new];
        tree.paths = list;
        tree.children = [NSMutableDictionary dictionaryWithObject:[NSMutableArray array] forKey:@""];
        for (NSString *path in list) {
            NSRange slash = [path rangeOfString:@"/" options:NSBackwardsSearch];
            NSString *parent = slash.location==NSNotFound ? @"" : [path substringToIndex:slash.location];
            if (!tree.children[parent] || tree.children[path] || [path hasPrefix:@"/"] || [path hasSuffix:@"/"]) return 0;
            [tree.children[parent] addObject:path];
            tree.children[path] = [NSMutableArray array];
        }
        NSTableColumn *column = [[NSTableColumn alloc] initWithIdentifier:@"Name"];
        column.width = app.card ? 380 : 412;
        [tree addTableColumn:column];
        tree.outlineTableColumn = column;
        tree.headerView = nil;
        tree.style = NSTableViewStyleSourceList;
        tree.rowHeight = 25;
        tree.allowsEmptySelection = NO;
        tree.dataSource = tree;
        tree.delegate = tree;
        NSScrollView *scroll = [NSScrollView new];
        scroll.hasVerticalScroller = YES;
        scroll.documentView = tree;
        [scroll.heightAnchor constraintEqualToConstant:MIN(228,list.count*28+18)].active = YES;
        int32_t key = add(scroll);
        if (!key) return 0;
        tree.tag = key;
        app.controls[@(key)] = tree;
        [tree reloadData];
        [tree selectPath:index];
        return key;
    }
}
@implementation MerSplit
- (CGFloat)splitView:(NSSplitView *)split constrainSplitPosition:(CGFloat)pos ofSubviewAt:(NSInteger)i {
    CGFloat width = self.bounds.size.width-self.dividerThickness;
    return MAX(width*.15,MIN(width*.85,pos));
}
- (void)mouseDown:(NSEvent *)event {
    [super mouseDown:event];
    int32_t value = (int32_t)round(self.subviews.firstObject.frame.size.width*100/(self.bounds.size.width-self.dividerThickness));
    if (value!=self.percent) {
        self.percent = value;
        app.event = self.handle;
        [app wake];
    }
}
@end
int32_t mer_split_view(const char *left,const char *right,int32_t percent) {
    @autoreleasepool {
        if (!app || !string(left) || !string(right) || percent<15 || percent>85) return 0;
        CGFloat width = app.card ? 412 : 444;
        MerSplit *split = [[MerSplit alloc] initWithFrame:NSMakeRect(0,0,width,116)];
        split.vertical = YES;
        split.dividerStyle = NSSplitViewDividerStyleThick;
        split.delegate = split;
        for (NSString *text in @[string(left),string(right)]) {
            MerRow *pane = [[MerRow alloc] initWithFrame:NSMakeRect(0,0,width/2,116)];
            NSTextField *body = [NSTextField wrappingLabelWithString:text];
            body.frame = NSInsetRect(pane.bounds,12,14);
            body.autoresizingMask = NSViewWidthSizable|NSViewHeightSizable;
            [pane addSubview:body];
            [split addSubview:pane];
        }
        [split.heightAnchor constraintEqualToConstant:116].active = YES;
        split.handle = add(split);
        mer_set_value(split.handle,percent);
        return split.handle;
    }
}

@implementation MerPalette
- (NSInteger)numberOfRowsInTableView:(NSTableView *)table { return self.matches.count; }
- (NSView *)tableView:(NSTableView *)table viewForTableColumn:(NSTableColumn *)column row:(NSInteger)row {
    return [NSTextField labelWithString:self.items[self.matches[row].integerValue]];
}
- (void)controlTextDidChange:(NSNotification *)note { [self filterCommands]; }
- (void)filterCommands {
    self.matches = [NSMutableArray array];
    for (NSUInteger i=0;i<self.items.count;i++)
        if (!self.query.stringValue.length || [self.items[i] localizedCaseInsensitiveContainsString:self.query.stringValue])
            [self.matches addObject:@(i)];
    [self.table reloadData];
    self.alert.buttons.firstObject.enabled = self.matches.count>0;
    if (self.matches.count) [self.table selectRowIndexes:[NSIndexSet indexSetWithIndex:0] byExtendingSelection:NO];
}
- (void)runCommand:(id)sender {
    if (self.table.selectedRow>=0) [self.alert.buttons.firstObject performClick:nil];
}
- (BOOL)control:(NSControl *)control textView:(NSTextView *)view doCommandBySelector:(SEL)command {
    if (command==@selector(insertNewline:)) { [self runCommand:nil]; return YES; }
    if (command==@selector(cancelOperation:)) { [self.alert.buttons.lastObject performClick:nil]; return YES; }
    if (command!=@selector(moveUp:) && command!=@selector(moveDown:)) return NO;
    NSInteger count = self.matches.count;
    if (!count) return YES;
    NSInteger row = (self.table.selectedRow+count+(command==@selector(moveUp:) ? -1 : 1))%count;
    [self.table selectRowIndexes:[NSIndexSet indexSetWithIndex:row] byExtendingSelection:NO];
    [self.table scrollRowToVisible:row];
    return YES;
}
- (void)open:(NSButton *)sender {
    self.alert = [NSAlert new];
    self.alert.messageText = @"Command Palette";
    [self.alert addButtonWithTitle:@"Run"];
    [self.alert addButtonWithTitle:@"Cancel"].keyEquivalent = @"\e";
    NSView *body = [[NSView alloc] initWithFrame:NSMakeRect(0,0,320,200)];
    self.query = [[NSSearchField alloc] initWithFrame:NSMakeRect(0,172,320,26)];
    self.query.placeholderString = @"Search commands";
    self.query.delegate = self;
    [body addSubview:self.query];
    NSScrollView *scroll = [[NSScrollView alloc] initWithFrame:NSMakeRect(0,0,320,162)];
    scroll.hasVerticalScroller = YES;
    self.table = [[NSTableView alloc] initWithFrame:scroll.bounds];
    NSTableColumn *col = [[NSTableColumn alloc] initWithIdentifier:@"Command"];
    col.width = 298;
    [self.table addTableColumn:col];
    self.table.headerView = nil;
    self.table.rowHeight = 28;
    self.table.dataSource = self;
    self.table.delegate = self;
    self.table.target = self;
    self.table.action = @selector(runCommand:);
    scroll.documentView = self.table;
    [body addSubview:scroll];
    self.alert.accessoryView = body;
    [self filterCommands];
    self.alert.window.initialFirstResponder = self.query;
    MerWindow *owner = app;
    [self.alert beginSheetModalForWindow:owner.window completionHandler:^(NSModalResponse result){
        NSInteger row = self.table.selectedRow;
        if (result==NSAlertFirstButtonReturn && row>=0 && !owner.closed) {
            owner.answers[@(sender.tag)] = self.matches[row];
            owner.event = (int32_t)sender.tag;
            [owner wake];
        }
        self.alert = nil;
    }];
    [self.alert.window makeFirstResponder:self.query];
}
@end

int32_t mer_command_palette(const char *trigger,const char *items) {
    @autoreleasepool {
        NSArray *commands = options(items,0);
        if (!commands) return 0;
        int32_t key = mer_secondary(trigger);
        if (!key) return 0;
        MerPalette *palette = [MerPalette new];
        palette.items = commands;
        app.panels[@(key)] = palette;
        app.answers[@(key)] = @(-1);
        NSButton *button = (NSButton *)app.controls[@(key)];
        button.target = palette;
        button.action = @selector(open:);
        button.keyEquivalent = @"k";
        button.keyEquivalentModifierMask = NSEventModifierFlagCommand;
        return key;
    }
}
int32_t mer_file_picker(const char *trigger) {
    @autoreleasepool {
        int32_t key = mer_secondary(trigger);
        if (!key) return 0;
        app.files[@(key)] = @"";
        NSButton *button = (NSButton *)app.controls[@(key)];
        button.action = @selector(pickFile:);
        button.cell.lineBreakMode = NSLineBreakByTruncatingMiddle;
        return key;
    }
}

@implementation MerNav
- (void)refresh {
    if (self.caption) self.caption.stringValue = [NSString stringWithFormat:@"%d of %d",self.current,self.count];
    for (NSView *v in self.arrangedSubviews) {
        if (![v isKindOfClass:NSButton.class]) continue;
        NSButton *button = (NSButton *)v;
        if (self.caption) button.enabled = !self.disabled && (button.tag<0 ? self.current>1 : self.current<self.count);
        else {
            button.enabled = !self.disabled;
            button.contentTintColor = button.tag==self.current ? NSColor.labelColor : NSColor.controlAccentColor;
            button.font = [NSFont systemFontOfSize:13 weight:button.tag==self.current ? NSFontWeightSemibold : NSFontWeightRegular];
        }
    }
}
- (void)move:(NSButton *)sender {
    int32_t next = (int32_t)sender.tag+(self.caption ? self.current : 0);
    if (self.current==next || !mer_set_value(self.handle,next)) return;
    app.event = self.handle;
    [app wake];
}
@end
int32_t mer_breadcrumb(const char *items,int32_t index) {
    @autoreleasepool {
        NSArray *labels = options(items,index);
        if (!labels) return 0;
        MerNav *nav = [MerNav new];
        nav.count = (int32_t)labels.count;
        for (NSInteger i=0;i<nav.count;i++) {
            if (i) [nav addArrangedSubview:[NSTextField labelWithString:@"›"]];
            NSButton *button = [NSButton buttonWithTitle:labels[i] target:nav action:@selector(move:)];
            button.bordered = NO;
            button.tag = i;
            button.cell.lineBreakMode = NSLineBreakByTruncatingMiddle;
            [nav addArrangedSubview:button];
        }
        [nav addArrangedSubview:[NSView new]];
        nav.handle = add(nav);
        mer_set_value(nav.handle,index);
        return nav.handle;
    }
}
int32_t mer_pagination(int32_t pages,int32_t page) {
    @autoreleasepool {
        if (!app || page<1 || page>pages) return 0;
        MerNav *nav = [MerNav new];
        nav.count = pages;
        nav.caption = [NSTextField labelWithString:@""];
        NSButton *back = [NSButton buttonWithTitle:@"Previous" target:nav action:@selector(move:)];
        NSButton *next = [NSButton buttonWithTitle:@"Next" target:nav action:@selector(move:)];
        back.tag = -1;
        next.tag = 1;
        for (NSView *view in @[back,[NSView new],nav.caption,[NSView new],next]) [nav addArrangedSubview:view];
        nav.handle = add(nav);
        mer_set_value(nav.handle,page);
        return nav.handle;
    }
}

@implementation MerLoading
- (void)showLoading:(BOOL)active {
    self.hidden = !active;
    [self.timer invalidate];
    self.timer = nil;
    if (self.wheel) {
        if (active) [self.wheel startAnimation:nil];
        else [self.wheel stopAnimation:nil];
    } else if (active && !NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion) {
        __weak MerLoading *weakSelf = self;
        self.timer = [NSTimer scheduledTimerWithTimeInterval:1.0/24 repeats:YES block:^(NSTimer *timer){
            (void)timer;
            weakSelf.needsDisplay = YES;
        }];
    }
}
- (void)dealloc { [_timer invalidate]; }
- (void)drawRect:(NSRect)dirtyRect {
    CGFloat alpha = self.timer ? .15+.06*sin(NSDate.timeIntervalSinceReferenceDate*4) : .15;
    [[NSColor.labelColor colorWithAlphaComponent:alpha] setFill];
    for (int i=0;i<self.lines;i++) {
        CGFloat width = self.bounds.size.width*(i==0 ? .62 : (i%2 ? 1 : .81));
        [[NSBezierPath bezierPathWithRoundedRect:NSMakeRect(0,i*21+4,width,12) xRadius:6 yRadius:6] fill];
    }
}
@end
int32_t mer_skeleton(int32_t lines,int32_t active) {
    @autoreleasepool {
        if (!app || lines<1 || lines>12 || active<0 || active>1) return 0;
        MerLoading *view = [MerLoading new];
        view.lines = lines;
        [view.heightAnchor constraintEqualToConstant:lines*21].active = YES;
        int32_t key = add(view);
        [view showLoading:active];
        return key;
    }
}
int32_t mer_spinner(const char *title,int32_t active) {
    @autoreleasepool {
        if (!app || !string(title) || active<0 || active>1) return 0;
        MerLoading *view = [MerLoading new];
        view.wheel = [[NSProgressIndicator alloc] initWithFrame:NSMakeRect(0,4,20,20)];
        view.wheel.style = NSProgressIndicatorStyleSpinning;
        view.wheel.indeterminate = YES;
        [view addSubview:view.wheel];
        NSTextField *caption = [NSTextField labelWithString:string(title)];
        caption.frame = NSMakeRect(30,5,app.card ? 382 : 414,18);
        [view addSubview:caption];
        [view.heightAnchor constraintEqualToConstant:28].active = YES;
        int32_t key = add(view);
        [view showLoading:active];
        return key;
    }
}

int32_t mer_avatar(const char *initials,int32_t tone) {
    @autoreleasepool {
        if (!app || !string(initials).length || !toneColor(tone)) return 0;
        MerRow *circle = [MerRow new];
        circle.radius = 26;
        circle.tint = toneColor(tone);
        [circle.widthAnchor constraintEqualToConstant:52].active = YES;
        [circle.heightAnchor constraintEqualToConstant:52].active = YES;
        NSTextField *text = [NSTextField labelWithString:string(initials)];
        text.font = [NSFont systemFontOfSize:17 weight:NSFontWeightSemibold];
        text.alignment = NSTextAlignmentCenter;
        text.frame = NSMakeRect(3,15,46,22);
        [circle addSubview:text];
        return add([NSStackView stackViewWithViews:@[circle,[NSView new]]]);
    }
}
int32_t mer_tag_input(const char *placeholder,const char *tags) {
    @autoreleasepool {
        NSString *value = string(tags);
        if (!app || !string(placeholder) || !value) return 0;
        NSArray *tokens = value.length ? [value componentsSeparatedByString:@"|"] : @[];
        if ([tokens containsObject:@""]) return 0;
        MerTags *field = [MerTags new];
        field.placeholderString = string(placeholder);
        field.accessibilityLabel = field.placeholderString;
        field.tokenizingCharacterSet = [NSCharacterSet characterSetWithCharactersInString:@",|\n"];
        field.objectValue = tokens;
        field.committed = tokens;
        field.controlSize = NSControlSizeLarge;
        field.bezelStyle = NSTextFieldRoundedBezel;
        field.cell.sendsActionOnEndEditing = YES;
        return bindControl(field,NULL);
    }
}
int32_t mer_combobox(const char *title,const char *items,int32_t index) {
    @autoreleasepool {
        NSArray *list = options(items,index);
        if (!list || !title) return 0;
        NSComboBox *box = [NSComboBox new];
        [box addItemsWithObjectValues:list];
        box.completes = YES;
        box.editable = YES;
        [box.widthAnchor constraintEqualToConstant:196].active = YES;
        int32_t key = bindControl(box,title);
        mer_set_value(key,index);
        return key;
    }
}
int32_t mer_data_grid(const char *headers,const char *rows,int32_t index) {
    @autoreleasepool {
        int32_t key = mer_table(headers,rows,index);
        if (!key) return 0;
        MerList *grid = (MerList *)app.controls[@(key)];
        NSMutableArray *order = [NSMutableArray array];
        for (NSInteger i=0;i<grid.numberOfRows;i++) [order addObject:@(i)];
        grid.order = order;
        for (NSTableColumn *col in grid.tableColumns)
            col.sortDescriptorPrototype = [NSSortDescriptor sortDescriptorWithKey:col.identifier ascending:YES];
        grid.gridStyleMask = NSTableViewSolidVerticalGridLineMask;
        return key;
    }
}

@implementation MerOverlay
- (void)closePanel:(id)sender {
    [self.shade removeFromSuperview];
    self.shade = nil;
    [app.window makeFirstResponder:self.trigger];
}
- (void)chooseItem:(NSButton *)sender {
    [self.readItems addIndex:sender.tag];
    app.answers[@(self.trigger.tag)] = @(sender.tag);
    [self closePanel:nil];
    app.event = (int32_t)self.trigger.tag;
    [app wake];
}
- (void)present:(NSButton *)sender {
    NSView *root = sender.window.contentView;
    if (self.shade || !root) return;
    self.trigger = sender;
    self.shade = [NSButton buttonWithTitle:@"" target:self action:@selector(closePanel:)];
    self.shade.bordered = NO;
    self.shade.frame = root.bounds;
    self.shade.wantsLayer = YES;
    self.shade.layer.backgroundColor = [NSColor colorWithWhite:0 alpha:.24].CGColor;
    [root addSubview:self.shade];
    CGFloat height = root.bounds.size.height;
    NSVisualEffectView *panel = [[NSVisualEffectView alloc] initWithFrame:NSMakeRect(root.bounds.size.width,0,310,height)];
    panel.material = NSVisualEffectMaterialSidebar;
    panel.state = NSVisualEffectStateActive;
    [self.shade addSubview:panel];
    NSTextField *heading = [NSTextField labelWithString:self.heading];
    heading.font = [NSFont boldSystemFontOfSize:17];
    heading.frame = NSMakeRect(18,height-41,230,25);
    [panel addSubview:heading];
    NSButton *close = [NSButton buttonWithTitle:@"Close" target:self action:@selector(closePanel:)];
    close.keyEquivalent = @"\e";
    close.frame = NSMakeRect(238,height-45,62,32);
    [panel addSubview:close];
    NSScrollView *scroll = [[NSScrollView alloc] initWithFrame:NSMakeRect(10,8,290,height-62)];
    scroll.hasVerticalScroller = YES;
    scroll.drawsBackground = NO;
    CGFloat size = MAX(scroll.bounds.size.height,42*self.items.count);
    NSView *content = [[NSView alloc] initWithFrame:NSMakeRect(0,0,270,size)];
    for (NSUInteger i=0;i<self.items.count;i++) {
        NSString *prefix = self.readItems && ![self.readItems containsIndex:i] ? @"●  " : @"";
        NSButton *item = [NSButton buttonWithTitle:[prefix stringByAppendingString:self.items[i]]
                                            target:self action:@selector(chooseItem:)];
        item.tag = i;
        item.alignment = NSTextAlignmentLeft;
        item.controlSize = NSControlSizeLarge;
        item.cell.lineBreakMode = NSLineBreakByTruncatingTail;
        item.frame = NSMakeRect(4,size-42*(i+1),264,38);
        [content addSubview:item];
    }
    scroll.documentView = content;
    [scroll.contentView scrollToPoint:NSMakePoint(0,size-scroll.bounds.size.height)];
    [panel addSubview:scroll];
    [root.window makeFirstResponder:close];
    NSPoint end = NSMakePoint(root.bounds.size.width-310,0);
    if (NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion) [panel setFrameOrigin:end];
    else [NSAnimationContext runAnimationGroup:^(NSAnimationContext *ctx){
        ctx.duration = .22;
        [panel.animator setFrameOrigin:end];
    } completionHandler:nil];
}
@end
static int32_t overlay(const char *trigger,const char *title,const char *items,BOOL notifications) {
    @autoreleasepool {
        NSArray *labels = options(items,0);
        if (!labels || !string(title)) return 0;
        int32_t key = mer_secondary(trigger);
        if (!key) return 0;
        MerOverlay *panel = [MerOverlay new];
        panel.heading = string(title);
        panel.items = labels;
        if (notifications) panel.readItems = [NSMutableIndexSet indexSet];
        app.hasOverlay = YES;
        app.panels[@(key)] = panel;
        app.answers[@(key)] = @(-1);
        NSButton *button = (NSButton *)app.controls[@(key)];
        button.target = panel;
        button.action = @selector(present:);
        return key;
    }
}
int32_t mer_notification_center(const char *trigger,const char *items) {
    return overlay(trigger,"Notifications",items,YES);
}
int32_t mer_drawer(const char *trigger,const char *title,const char *items) {
    return overlay(trigger,title,items,NO);
}

int32_t mer_menu_bar(const char *menus) {
    @autoreleasepool {
        NSArray *lines = [string(menus) componentsSeparatedByString:@"\n"];
        if (!app || !lines.count) return 0;
        NSStackView *bar = [NSStackView new];
        NSMutableArray<NSMenuItem *> *commands = [NSMutableArray array];
        for (NSString *line in lines) {
            NSArray *parts = [line componentsSeparatedByString:@"|"];
            if (parts.count<2 || [parts containsObject:@""]) return 0;
            NSPopUpButton *menu = [[NSPopUpButton alloc] initWithFrame:NSZeroRect pullsDown:YES];
            menu.bordered = NO;
            [menu.menu addItemWithTitle:parts[0] action:nil keyEquivalent:@""];
            for (NSUInteger i=1;i<parts.count;i++) {
                NSMenuItem *item = [menu.menu addItemWithTitle:parts[i] action:@selector(choose:) keyEquivalent:@""];
                item.target = app;
                item.tag = commands.count;
                [commands addObject:item];
            }
            [bar addArrangedSubview:menu];
        }
        [bar addArrangedSubview:[NSView new]];
        int32_t key = add(bar);
        if (!key) return 0;
        for (NSMenuItem *item in commands) item.representedObject = @(key);
        app.answers[@(key)] = @(-1);
        return key;
    }
}

int32_t mer_status_bar(const char *message,const char *detail) {
    @autoreleasepool {
        if (!app || !string(message) || !string(detail)) return 0;
        NSTextField *left = [NSTextField labelWithString:string(message)];
        NSTextField *right = [NSTextField labelWithString:string(detail)];
        left.font = right.font = [NSFont systemFontOfSize:12];
        right.textColor = NSColor.secondaryLabelColor;
        left.lineBreakMode = right.lineBreakMode = NSLineBreakByTruncatingTail;
        NSStackView *line = [NSStackView stackViewWithViews:@[left,[NSView new],right]];
        line.edgeInsets = NSEdgeInsetsMake(6,10,6,10);
        int32_t key = add(line);
        if (key) app.controls[@(key)] = left;
        return key;
    }
}

static int32_t listControl(const char *items,int32_t index,BOOL timeline) {
    @autoreleasepool {
        NSArray *labels = options(items,index);
        if (!labels) return 0;
        NSMutableArray *rows = [NSMutableArray array];
        for (NSString *label in labels) [rows addObject:@[label]];
        int32_t key = listView(@[@"Items"],rows,nil,index);
        if (!key) return 0;
        MerList *list = (MerList *)app.controls[@(key)];
        list.headerView = nil;
        list.timeline = timeline;
        list.usesAlternatingRowBackgroundColors = !timeline;
        list.silent = YES;
        [list reloadData];
        mer_set_value(key,index);
        return key;
    }
}
int32_t mer_list_view(const char *items,int32_t index) { return listControl(items,index,NO); }
int32_t mer_timeline(const char *items,int32_t index) { return listControl(items,index,YES); }

@implementation MerMedia
- (BOOL)displayValue:(int32_t)value {
    if (self.zoomable ? (value<100 || value>300) : (value<0 || value>=(NSInteger)self.images.count)) return NO;
    self.current = value;
    NSImage *image = self.images[self.zoomable ? 0 : value];
    self.picture.image = image;
    self.caption.stringValue = self.zoomable ? [NSString stringWithFormat:@"%d%%",value] :
        [NSString stringWithFormat:@"%d of %ld",value+1,(long)self.images.count];
    self.back.enabled = !self.zoomable || value>100;
    self.next.enabled = !self.zoomable || value<300;
    NSSize size = self.viewport.contentSize;
    CGFloat scale = MIN(size.width/image.size.width,size.height/image.size.height);
    if (self.zoomable) scale *= value/100.0;
    NSSize frame = NSMakeSize(MAX(size.width,round(scale*image.size.width)),MAX(size.height,round(scale*image.size.height)));
    [self.picture setFrameSize:frame];
    [self.viewport.contentView scrollToPoint:NSMakePoint((frame.width-size.width)/2,(frame.height-size.height)/2)];
    [self.viewport reflectScrolledClipView:self.viewport.contentView];
    return YES;
}
- (void)step:(NSButton *)sender {
    int32_t count = (int32_t)self.images.count;
    int32_t value = self.zoomable ? MAX(100,MIN(300,self.current+(int32_t)sender.tag*25))
                                  : (self.current+(int32_t)sender.tag+count)%count;
    if (value==self.current || ![self displayValue:value]) return;
    if (!NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion) {
        self.picture.alphaValue = .5;
        [NSAnimationContext runAnimationGroup:^(NSAnimationContext *ctx){
            ctx.duration = .18;
            self.picture.animator.alphaValue = 1;
        } completionHandler:nil];
    }
    app.event = self.handle;
    [app wake];
}
@end
static int32_t mediaView(NSArray<NSString *> *paths,int32_t value,BOOL zoomable) {
    if (!app || !paths.count || (zoomable && (value<100 || value>300))) return 0;
    NSMutableArray *images = [NSMutableArray array];
    for (NSString *path in paths) {
        NSImage *image = [[NSImage alloc] initWithContentsOfFile:path];
        if (!image.isValid || image.size.width<=0 || image.size.height<=0) return 0;
        [images addObject:image];
    }
    MerMedia *media = [MerMedia new];
    media.orientation = NSUserInterfaceLayoutOrientationVertical;
    media.images = images;
    media.zoomable = zoomable;
    CGFloat width = app.card ? 412 : 444;
    NSRect bounds = NSMakeRect(0,0,width,240);
    NSScrollView *scroll = [[NSScrollView alloc] initWithFrame:bounds];
    scroll.drawsBackground = NO;
    scroll.scrollerStyle = NSScrollerStyleOverlay;
    scroll.hasVerticalScroller = scroll.hasHorizontalScroller = zoomable;
    scroll.autohidesScrollers = YES;
    media.viewport = scroll;
    media.picture = [[NSImageView alloc] initWithFrame:bounds];
    media.picture.imageScaling = NSImageScaleProportionallyUpOrDown;
    scroll.documentView = media.picture;
    [scroll.heightAnchor constraintEqualToConstant:240].active = YES;
    [scroll.widthAnchor constraintEqualToConstant:width].active = YES;
    [media addArrangedSubview:scroll];
    media.back = [NSButton buttonWithTitle:zoomable ? @"−" : @"Previous" target:media action:@selector(step:)];
    media.next = [NSButton buttonWithTitle:zoomable ? @"+" : @"Next" target:media action:@selector(step:)];
    media.back.accessibilityLabel = zoomable ? @"Zoom out" : @"Previous image";
    media.next.accessibilityLabel = zoomable ? @"Zoom in" : @"Next image";
    media.back.tag = -1;
    media.next.tag = 1;
    media.caption = [NSTextField labelWithString:@""];
    [media addArrangedSubview:[NSStackView stackViewWithViews:@[media.back,media.caption,media.next]]];
    media.handle = add(media);
    [media displayValue:value];
    return media.handle;
}
int32_t mer_carousel(const char *paths,int32_t index) {
    @autoreleasepool { return mediaView(options(paths,index),index,NO); }
}
int32_t mer_image_viewer(const char *path,int32_t zoom) {
    @autoreleasepool { return string(path).length ? mediaView(@[string(path)],zoom,YES) : 0; }
}

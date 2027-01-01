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

@interface MerWindow : NSObject <NSWindowDelegate>
@property(nonatomic,strong) NSWindow *window;
@property(nonatomic,strong) NSStackView *stack;
@property(nonatomic,strong) NSStackView *card;
@property(nonatomic,strong) NSMutableDictionary<NSNumber *, NSView *> *controls;
@property(nonatomic,strong) NSMutableIndexSet *checks;
@property(nonatomic,strong) NSScrollView *scroll;
@property(nonatomic) int32_t event;
@property(nonatomic) BOOL closed;
@property(nonatomic) BOOL waiting;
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
- (void)activate:(NSControl *)sender {
    self.event = (int32_t)sender.tag;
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
        if ([view isKindOfClass:NSTextField.class]) [(NSTextField *)view setStringValue:value];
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

int32_t mer_value(int32_t handle) {
    NSView *v = app.controls[@(handle)];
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
    if (!v || value < 0) return 0;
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
        if (![input isKindOfClass:NSTextField.class] || !input.editable) return -1;
        const char *bytes = input.stringValue.UTF8String;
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

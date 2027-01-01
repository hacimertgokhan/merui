#import <AppKit/AppKit.h>
#import "merui.h"

static NSColor *color(unsigned rgb) {
    return [NSColor colorWithSRGBRed:((rgb >> 16) & 255) / 255.0
                              green:((rgb >> 8) & 255) / 255.0
                               blue:(rgb & 255) / 255.0 alpha:1];
}

@interface MerSurface : NSView
@end

@implementation MerSurface
- (BOOL)isOpaque { return YES; }
- (void)drawRect:(NSRect)dirtyRect {
    [color(0x0C0D18) setFill];
    NSRectFill(dirtyRect);
}
@end

@interface MerWindow : NSObject <NSWindowDelegate>
@property(nonatomic,strong) NSWindow *window;
@property(nonatomic,strong) NSStackView *stack;
@property(nonatomic,strong) NSMutableDictionary<NSNumber *, NSView *> *controls;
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
        app.window.appearance = [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];
        app.window.backgroundColor = color(0x0C0D18);
        app.stack = [NSStackView new];
        app.stack.orientation = NSUserInterfaceLayoutOrientationVertical;
        app.stack.alignment = NSLayoutAttributeLeading;
        app.stack.spacing = 16;
        app.stack.translatesAutoresizingMaskIntoConstraints = NO;
        app.window.contentView = [[MerSurface alloc] initWithFrame:app.window.contentView.bounds];
        NSView *content = app.window.contentView;
        [content addSubview:app.stack];
        [NSLayoutConstraint activateConstraints:@[
            [app.stack.leadingAnchor constraintEqualToAnchor:content.leadingAnchor constant:28],
            [app.stack.trailingAnchor constraintEqualToAnchor:content.trailingAnchor constant:-28],
            [app.stack.topAnchor constraintEqualToAnchor:content.topAnchor constant:28]
        ]];
        return 1;
    }
}

static int32_t add(NSView *view) {
    if (!app || app.closed || serial == INT32_MAX) return 0;
    int32_t handle = ++serial;
    app.controls[@(handle)] = view;
    [app.stack addArrangedSubview:view];
    [view.widthAnchor constraintEqualToConstant:404].active = YES;
    return handle;
}

static int32_t textRow(const char *s, BOOL heading) {
    @autoreleasepool {
        NSString *value = string(s);
        if (!app || !value) return 0;
        NSTextField *label = [NSTextField wrappingLabelWithString:value];
        label.preferredMaxLayoutWidth = 404;
        label.font = [NSFont systemFontOfSize:heading ? 26 : 14
                                       weight:heading ? NSFontWeightSemibold : NSFontWeightRegular];
        label.textColor = color(heading ? 0xE0E2F0 : 0xB3A9E2);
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
            button.contentTintColor = color(0x7EC8B8);
        } else {
            button = [NSButton buttonWithTitle:value target:app action:@selector(activate:)];
            button.controlSize = NSControlSizeLarge;
            button.bezelColor = color(0x9D91D6);
        }
        button.tag = add(button);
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
    NSButton *button = (NSButton *)app.controls[@(handle)];
    return [button isKindOfClass:NSButton.class] && button.state == NSControlStateValueOn;
}
int32_t mer_set_text(int32_t handle, const char *s) {
    @autoreleasepool {
        NSString *value = string(s);
        NSView *view = app.controls[@(handle)];
        if (!value) return 0;
        if ([view isKindOfClass:NSTextField.class]) [(NSTextField *)view setStringValue:value];
        else if ([view isKindOfClass:NSButton.class]) [(NSButton *)view setTitle:value];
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
    if (![view isKindOfClass:NSButton.class]) return 0;
    [(NSButton *)view setEnabled:enabled != 0];
    return 1;
}

int32_t mer_next(void) {
    @autoreleasepool {
        if (!app || app.closed) return 0;
        [app.window.contentView layoutSubtreeIfNeeded];
        [app.window setContentSize:NSMakeSize(460, ceil(app.stack.fittingSize.height) + 56)];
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

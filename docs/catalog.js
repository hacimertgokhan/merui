// Shared by the documentation and snippet checks. Argument order follows merui.h.
const controls = [
  [
    "menu_bar",
    "Menu Bar",
    "Navigation",
    "Group window commands into menus that work with a mouse or keyboard.",
    [
      "File|New window|Open file|Export PDF\nEdit|Undo|Redo|Select all\nView|Zoom in|Zoom out|Actual size",
    ],
    "Separate menu groups with line feeds. The first label in each group is its heading. Commands are numbered from zero across groups. The preview reports the selected command without modifying files.",
  ],
  [
    "status_bar",
    "Status Bar",
    "Feedback",
    "Pair a short status message with a detail at the edge of a window.",
    ["All changes saved", "12 files"],
    "Try a different sync state below the preview. In your app, update the message with set_text. The trailing detail stays in place.",
  ],
  [
    "list_view",
    "List View",
    "Selection",
    "Choose one destination from a compact list.",
    ["Library|Recent|Shared|Favorites", 0],
    "Select a row with a click or the arrow keys. Items are separated by pipes. The selected index starts at zero.",
  ],
  [
    "timeline",
    "Timeline",
    "Navigation",
    "Follow a sequence of milestones and select the current step.",
    ["Draft created|Design review|Ready to publish|Published", 1],
    "Select a milestone to mark earlier steps complete. The selected index starts at zero. Use set_value to move the timeline from your application.",
  ],
  [
    "carousel",
    "Carousel",
    "Display",
    "Browse three landscape illustrations with arrows, dots or a swipe.",
    ["../docs/alpine.jpg|../docs/dusk.jpg|../docs/lunar.jpg", 0],
    "Use the left and right arrow keys or swipe in the preview. The carousel wraps in both directions. Native examples use local paths relative to the desktop directory. All files must be readable.",
  ],
  [
    "image_viewer",
    "Image Viewer",
    "Display",
    "Zoom into an image and pan to explore its details.",
    ["../docs/lunar.jpg", 100],
    "Use + and − to zoom from 100% to 300%. Drag the enlarged image or use the arrow keys in the preview. Double-click to return to fit. Run the native example from the desktop directory and scroll to pan.",
  ],
  [
    "avatar",
    "Avatar",
    "Display",
    "Represent a person with initials and a color.",
    ["AL", 0],
    "Use one or two initials and choose a tone. Blue (0), green (1), orange (2) and red (3) match the desktop palette. The avatar is a display element.",
  ],
  [
    "tag_input",
    "Tag Input",
    "Text entry",
    "Turn short labels into individually removable tags.",
    ["Add tag", "Design|Desktop"],
    "Type a tag and press Enter or comma. Use Backspace on an empty field to remove the last tag. Read the committed tags as a pipe-separated string. Pass an empty string to start with no tags.",
  ],
  [
    "combobox",
    "Combobox",
    "Selection",
    "Search a list or type a custom value.",
    ["Language", "Blood|Rust|C|C++|C#|Swift", 0],
    "Type to find suggestions. Use the arrow keys and Enter to select a match, or enter custom text. Read the current text with read. The value is the matching index or −1 for custom text.",
  ],
  [
    "notification_center",
    "Notification Center",
    "Feedback",
    "Review updates and keep track of unread notifications.",
    ["Notifications", "Export complete|New comment|Backup finished"],
    "Open an update to mark it as read. Reopen the panel to see the remaining unread indicators. The event reports the original item index. These notifications stay inside your app.",
  ],
  [
    "drawer",
    "Drawer",
    "Navigation",
    "Open a side panel with destinations for the current window.",
    ["Browse library", "Library", "Recent|Shared|Favorites|Trash"],
    "Choose a destination to close the panel and return its index. Escape or a click outside closes the preview without changing the selection.",
  ],
  [
    "data_grid",
    "Data Grid",
    "Data",
    "Sort a collection by column while keeping the same record selected.",
    [
      "Project|Owner|Files",
      "Studio|Avery|24\nAtlas|Sam|8\nOrbit|Jules|12\nHarbor|Kai|36",
      0,
    ],
    "Select a row or use the arrow keys. Click a header to switch between ascending and descending order. Selection uses the original row index. Separate columns with pipes and rows with line feeds. Cells are read-only.",
  ],
  [
    "command_palette",
    "Command Palette",
    "Actions",
    "Find a command by name and run it without leaving the keyboard.",
    [
      "Commands",
      "New document|Open document|Open folder|Export PDF|Show settings",
    ],
    "Press Command-K or Ctrl-K on this page to open the palette. Filter the list, move with the arrow keys and press Enter. Escape cancels. The result is the original zero-based command index, starting at −1. The demo reports your choice without performing the action.",
  ],
  [
    "breadcrumb",
    "Breadcrumb",
    "Navigation",
    "Select a location along a path.",
    ["Library|Design|Icons", 2],
    "Separate levels with pipes. The active segment uses a zero-based index. The path stays visible so you can move between levels.",
  ],
  [
    "pagination",
    "Pagination",
    "Navigation",
    "Move one page at a time through a collection.",
    [8, 3],
    "Pass the total page count first, then the current page. Pages start at 1. Previous and Next stop at the first and last pages.",
  ],
  [
    "file_picker",
    "File Picker",
    "Actions",
    "Choose a single local file with the system file dialog.",
    ["Choose file"],
    "The browser shows the name only. It never reads or uploads the file contents. In a native app, read the UTF-8 path after selection. The buffer needs one byte beyond the returned length for the terminator. Canceling preserves the previous selection.",
  ],
  [
    "skeleton",
    "Skeleton",
    "Feedback",
    "Reserve space for text while content loads.",
    [3, 1],
    "Choose 1 to 12 lines. Set the second argument to 1 to show the placeholder or 0 to hide it. The browser preview replaces the placeholder with sample content.",
  ],
  [
    "spinner",
    "Spinner",
    "Feedback",
    "Show that work is in progress when its duration is unknown.",
    ["Syncing files", 1],
    "Use 1 to show the indicator or 0 to hide it. The preview simulates a completed sync. Keep the native event loop responsive while work runs.",
  ],
  [
    "color_picker",
    "Color Picker",
    "Selection",
    "Choose an accent from the palette or open the system color picker.",
    ["Accent color", 0x3478f6],
    "Click the large swatch to mix a custom color. The native control reads and writes a 24-bit sRGB integer without alpha. The preset palette is part of this browser demo.",
  ],
  [
    "time_picker",
    "Time Picker",
    "Dates",
    "Set the time for a daily reminder.",
    ["Reminder", 570],
    "Pass minutes since midnight, from 0 through 1439. For example, 9:30 AM is 570. Display formatting follows the platform.",
  ],
  [
    "stepper",
    "Stepper",
    "Values",
    "Adjust a quantity one unit at a time.",
    ["Copies", 1, 10, 3],
    "Both limits are inclusive and nonnegative. Use the arrows to change the number of copies. The value stops at each limit.",
  ],
  [
    "radio_group",
    "Radio Group",
    "Selection",
    "Choose one export quality from a set of options.",
    ["Original|Balanced|Compact", 1],
    "Separate options with pipes and use a zero-based selection index. Each group maintains its own selection.",
  ],
  [
    "tree_view",
    "Tree View",
    "Navigation",
    "Explore a hierarchy of folders and files.",
    [
      "Workspace|Workspace/Design|Workspace/Design/Colors|Workspace/Design/Icons|Workspace/Notes|Archive|Archive/Drafts",
      2,
    ],
    "Use pipes between paths and slashes between levels. List each parent before its children. Open folders with the disclosure arrows. Selection uses the original path index, even when other branches collapse.",
  ],
  [
    "split_view",
    "Split View",
    "Structure",
    "Drag the divider to resize two text panes.",
    ["Library", "Preview", 40],
    "The first pane takes 15 to 85 percent of the available width. In the browser, focus the divider and use the arrow keys or press Home and End. Double-click to center it.",
  ],
  [
    "date_picker",
    "Date Picker",
    "Dates",
    "Choose a due date in a compact field.",
    ["Due date", 20270118],
    "Use an eight-digit Gregorian date in YYYYMMDD format. The native picker follows the system locale. Dates outside 1900–9999 and impossible days are rejected.",
  ],
  [
    "calendar",
    "Calendar",
    "Dates",
    "Browse months and select a day for the next review.",
    [20270118],
    "Use the arrows to browse months. Select a day to update the example. The value is a calendar date without a time or time zone.",
  ],
  [
    "context_menu",
    "Context Menu",
    "Actions",
    "Keep file commands close to the document they affect.",
    ["Proposal.pdf", "Open|Duplicate|Rename"],
    "Right-click the file or activate its button. Use the arrow keys to move between commands and Escape to dismiss. The last command index starts at −1.",
  ],
  [
    "popover",
    "Popover",
    "Feedback",
    "Show details next to a control without changing views.",
    ["Sync status", "Up to date", "All files are saved to this device."],
    "The trigger emits an event when the panel opens. Click outside or press Escape to dismiss the preview.",
  ],
  [
    "toolbar",
    "Toolbar",
    "Actions",
    "Keep frequently used commands visible in one row.",
    ["New|Copy|Share"],
    "Separate commands with pipes. Each click emits the toolbar handle. Read the last action index with value. It starts at −1 and is read-only.",
  ],
  [
    "accordion",
    "Accordion",
    "Structure",
    "Reveal supporting details without leaving the current view.",
    ["File details", "PDF document · 2.4 MB · 12 pages", 0],
    "Each section expands independently. Start collapsed with 0 or expanded with 1. Place multiple sections in a stack to build a group.",
  ],
  [
    "modal",
    "Modal",
    "Feedback",
    "Ask for confirmation before publishing a workspace.",
    [
      "Review changes",
      "Publish changes?",
      "Everyone on your team will see the new version.",
      "Publish",
    ],
    "The trigger emits its event after the dialog closes. Read 1 for Publish, 0 for Cancel or −1 before the first response. Press Escape to cancel.",
  ],
  [
    "toast",
    "Toast",
    "Feedback",
    "Acknowledge a completed action without interrupting the next one.",
    ["Save changes", "Changes saved"],
    "Click the trigger to show a two-second notice. Repeating the action replaces the previous message and restarts the timer.",
  ],
  [
    "tooltip",
    "Tooltip",
    "Feedback",
    "Attach a short hint to an existing control.",
    ["Export", "Save a PDF to Downloads"],
    "Hover over Export to see the hint. In the browser you can also focus or tap it. The tooltip call returns success. Listen for events on the original button.",
  ],
  [
    "tabs",
    "Tabs",
    "Navigation",
    "Switch between related views in the same space.",
    [
      "Today|Week|Month",
      "3 tasks due today|12 tasks this week|38 tasks this month",
      0,
    ],
    "Separate labels and text pages with pipes. Provide one page per label. Select a tab to update the initial index in the example.",
  ],
  [
    "sidebar",
    "Sidebar",
    "Navigation",
    "Browse sections with a persistent list beside the current page.",
    ["Library|Shared|Trash", "24 documents|8 shared files|2 deleted files", 0],
    "Pass matching lists of labels and text pages separated by pipes. Read the selected index with value or change it silently with set_value.",
  ],
  [
    "table",
    "Table",
    "Data",
    "Select a row in a read-only list of files.",
    [
      "Name|Kind|Size",
      "Outline|PDF|84 KB\nDraft|Text|12 KB\nCover|PNG|2 MB",
      0,
    ],
    "Separate columns with pipes and rows with line feeds. Each row needs the same number of cells as the header. Selection starts at zero.",
  ],
  [
    "card",
    "Card",
    "Display",
    "Group related controls in a single surface with a title and optional subtitle.",
    ["Cloud storage", "12 GB of 20 GB used", 0],
    "Choose Surface (0), Tinted (1) or Outline (2). Create children after opening the card, then call end_card before adding siblings. Cards cannot nest. Each child keeps its own handle.",
  ],
  [
    "badge",
    "Badge",
    "Display",
    "Show a compact status beside related content.",
    ["Synced", 1],
    "Choose Info (0), Success (1), Warning (2) or Error (3). Always use a descriptive label so color is not the only cue.",
  ],
  [
    "profile",
    "Profile",
    "Display",
    "Pair an initials avatar with a name and a supporting line.",
    ["AL", "Avery Lee", "Workspace owner"],
    "Supply one or two initials. Use the supporting line for a role, team or other short identifier.",
  ],
  [
    "banner",
    "Banner",
    "Display",
    "Explain a change or problem without interrupting the current task.",
    ["Backup complete", "Your files are up to date.", 1],
    "Use Info (0), Success (1), Warning (2) or Error (3). A banner stays in the layout and does not interrupt the event loop.",
  ],
  [
    "stat",
    "Stat card",
    "Display",
    "Highlight one measurement with a label and supporting context.",
    ["Files updated", "1,248", "+12% this week"],
    "Pass formatted strings. Your app controls the number format, units and comparison period.",
  ],
  [
    "detail",
    "Detail row",
    "Display",
    "Align a short label and its value on opposite sides of a row.",
    ["Last backup", "Today, 9:41 AM"],
    "Place related rows inside a card. The value is display text and does not emit events.",
  ],
  [
    "button",
    "Button",
    "Actions",
    "Give the most important action in a window a prominent, filled button.",
    ["Save changes"],
    "Use a verb that explains the result. A click emits the button handle. Disable it while work is in progress.",
  ],
  [
    "secondary",
    "Secondary button",
    "Actions",
    "Offer a quieter action alongside the primary task.",
    ["Restore defaults"],
    "Use for actions such as Cancel or Reset. A click emits the same kind of event as a primary button.",
  ],
  [
    "input",
    "Text field",
    "Text entry",
    "Collect a single line of editable text.",
    ["Workspace name"],
    "The placeholder disappears as you type. Press Return to submit. Read the UTF-8 value from the field handle.",
  ],
  [
    "search",
    "Search field",
    "Text entry",
    "Give a search query a dedicated input with a clear action.",
    ["Search files"],
    "Press Return to submit a query. Your application supplies the search logic and results.",
  ],
  [
    "password",
    "Password field",
    "Text entry",
    "Mask sensitive text while the user types.",
    ["Enter password"],
    "Try this example with dummy text only. Masking affects display. Keep the underlying value out of logs and clear it after use.",
  ],
  [
    "check",
    "Checkbox",
    "Selection",
    "Let people include or exclude an option before confirming a choice.",
    ["Include subfolders", 1],
    "Read the checked state after the control emits its handle. A checked box returns 1 and an empty box returns 0.",
  ],
  [
    "toggle",
    "Toggle",
    "Selection",
    "Turn a setting on or off with an immediate visual response.",
    ["Show line numbers", 1],
    "Use a switch for a setting that takes effect immediately. Read the new state after the switch emits its handle.",
  ],
  [
    "select",
    "Dropdown",
    "Selection",
    "Choose one option from a menu without taking up extra space.",
    ["Text size", "Small|Medium|Large", 1],
    "Separate nonempty item names with a vertical bar. The first option has index 0. Read the selected index with the value accessor.",
  ],
  [
    "segments",
    "Segmented control",
    "Selection",
    "Keep a small set of related options visible and select one at a time.",
    ["System|Light|Dark", 0],
    "Items use a vertical bar as a separator. The selection is zero-based. Use the theme function to apply the selected appearance to a native window.",
  ],
  [
    "slider",
    "Slider",
    "Values",
    "Adjust a numeric setting across a continuous track.",
    ["Volume", 65],
    "The range is 0 to 100. Use the arrow keys for small changes. The native control reports an integer when the change is committed.",
  ],
  [
    "progress",
    "Progress bar",
    "Values",
    "Show how much of a task has finished.",
    [40],
    "Supply a percentage between 0 and 100. Update the handle as work completes. The bar itself emits no events.",
  ],
  [
    "heading",
    "Heading",
    "Structure",
    "Introduce a window or a major part of the interface.",
    ["Workspace"],
    "Create the heading before the controls it describes. The platform chooses a larger system font.",
  ],
  [
    "label",
    "Label",
    "Structure",
    "Explain a setting or display a short status message.",
    ["Changes are saved automatically."],
    "Keep supporting text short. Retain the handle to update the message when the application state changes.",
  ],
  [
    "section",
    "Section header",
    "Structure",
    "Organize related controls under a compact title.",
    ["Appearance"],
    "Place the header immediately before its controls. It adds a visual boundary without creating a separate layout container.",
  ],
  [
    "divider",
    "Divider",
    "Structure",
    "Separate adjacent groups with a subtle horizontal rule.",
    [],
    "A divider is a visual element in the vertical stack. It has no arguments, input state or action event.",
  ],
].map(([id, name, group, description, args, note]) => ({
  id,
  name,
  group,
  description,
  args,
  note,
}));
const languages = ["Blood", "Rust", "C", "C++", "C#"];
const paths = [
  "examples/preferences/main.blood",
  "examples/rust/main.rs",
  "examples/c/main.c",
  "examples/cpp/main.cpp",
  "examples/csharp/Program.cs",
];

function example(item, lang, full = false, args = item.args) {
  const blood = lang === "Blood",
    rust = lang === "Rust",
    cpp = lang === "C++",
    cs = lang === "C#";
  const end = blood ? "" : ";";
  function call(method, ...params) {
    const name = blood
      ? "merui.Desktop." + method
      : cs
        ? "Desktop." +
          method.replace(/(^|_)([a-z])/g, (_, a, b) => b.toUpperCase())
        : cpp
          ? "app." +
            ({ set_text: "text", set_progress: "update" }[method] || method)
          : "mer_" + method;
    return name + "(" + params.join(", ") + ")";
  }
  function literal(a) {
    if (typeof a === "number") return String(a);
    const quoted = JSON.stringify(a);
    return (blood || rust ? "c" : "") + quoted + (rust ? ".as_ptr()" : "");
  }
  const def = blood || rust ? "let" : cs ? "var" : cpp ? "auto" : "int";
  const create =
    item.id === "tooltip"
      ? call("button", literal(args[0]))
      : call(item.id, ...args.slice(0, item.args.length).map(literal));
  const code = [def + " control = " + create + end];
  if (item.id === "tooltip")
    code.push(
      (blood ? "let _attached = " : "") +
        call("tooltip", "control", literal(args[1])) +
        end,
    );
  if (item.id === "card") {
    code.push(
      def +
        " " +
        (blood || rust ? "_usage" : "usage") +
        " = " +
        call("progress", "60") +
        end,
      def +
        " " +
        (blood || rust ? "_sync" : "syncControl") +
        " = " +
        call("toggle", literal("Sync automatically"), String(args[3] ?? 1)) +
        end,
      (blood ? "let _closed = " : "") + call("end_card") + end,
    );
  }
  const action = [
    "menu_bar",
    "list_view",
    "timeline",
    "carousel",
    "image_viewer",
    "tag_input",
    "combobox",
    "notification_center",
    "drawer",
    "data_grid",
    "command_palette",
    "breadcrumb",
    "pagination",
    "file_picker",
    "color_picker",
    "time_picker",
    "stepper",
    "radio_group",
    "tree_view",
    "split_view",
    "date_picker",
    "calendar",
    "context_menu",
    "toolbar",
    "accordion",
    "tabs",
    "sidebar",
    "modal",
    "table",
    "button",
    "secondary",
    "check",
    "toggle",
    "slider",
    "segments",
    "select",
    "search",
    "input",
    "password",
  ].includes(item.id);
  const consume = (expr) => (blood ? "let _result = " : "") + expr + end;
  let handler = "";
  if (action) {
    if (["button", "secondary"].includes(item.id)) {
      handler = consume(
        call(
          "set_text",
          "control",
          literal(item.id === "button" ? "Saved" : "Defaults restored"),
        ),
      );
    } else if (["check", "toggle"].includes(item.id)) {
      const expr = call("checked", "control");
      handler =
        def +
        " " +
        (blood || rust ? "_enabled" : "enabled") +
        " = " +
        expr +
        end;
    } else if (
      [
        "input",
        "password",
        "search",
        "file_picker",
        "tag_input",
        "combobox",
      ].includes(item.id)
    ) {
      handler = blood
        ? "let buffer: Vec<u8> = Vec.filled(256, 0)\nlet _length = merui.Desktop.read(control, mut buffer)"
        : rust
          ? "let mut buffer = [0; 256];\nlet _length = mer_read(control, buffer.as_mut_ptr(), buffer.len());"
          : cs
            ? "var buffer = new byte[256];\nvar length = Desktop.Read(control, buffer);"
            : "char buffer[256];\nint length = " +
              call("read", "control", "buffer", "sizeof buffer") +
              ";";
    } else if (item.id === "segments") {
      handler = consume(call("theme", call("value", "control")));
    } else {
      handler =
        def +
        " " +
        (blood || rust ? "_value" : "value") +
        " = " +
        call("value", "control") +
        end;
    }
  }
  if (item.id === "combobox" && args.length > 3)
    code.push(consume(call("set_text", "control", literal(args[3]))));
  const loading = ["skeleton", "spinner"].includes(item.id);
  if (item.id === "file_picker") handler = handler.replaceAll("256", "4096");
  if (loading) {
    code.push(
      def +
        (rust ? " loading_button = " : " loadingButton = ") +
        call("secondary", literal("Toggle loading")) +
        end,
    );
    handler = consume(
      call("set_value", "control", "1 - " + call("value", "control")),
    );
  }
  const eventTarget = loading
    ? rust
      ? "loading_button"
      : "loadingButton"
    : "control";
  if (!full) {
    if (handler)
      code.push("", "// Inside the event handler for " + eventTarget, handler);
    if (item.id === "progress")
      code.push(
        "// As the task advances",
        consume(call("set_progress", "control", "80")),
      );
    return code.join("\n");
  }
  const lines = code.slice();
  const indent = (text, n) =>
    text
      .split("\n")
      .map((x) => (x ? " ".repeat(n) + x : x))
      .join("\n");
  const title = literal(item.name);
  if (blood || rust) {
    lines.push(
      "loop {",
      "    let event = " + call("next") + end,
      "    if event == 0 || control == 0 { break" + end + " }",
    );
    if (handler)
      lines.push(
        "    if event == " + eventTarget + " {",
        indent(handler, 8),
        "    }",
      );
    lines.push("}");
  } else {
    lines.push(
      "if (control == 0) { " +
        (lang === "C" ? "mer_close(); " : "") +
        "return 1; }",
      "int eventId;",
      "while ((eventId = " + call("next") + ") != 0) {",
    );
    if (handler)
      lines.push(
        "    if (eventId == " + eventTarget + ") {",
        indent(handler, 8),
        "    }",
      );
    lines.push("}");
  }
  const body = lines.join("\n");
  if (blood)
    return [
      "namespace preferences",
      "",
      "pub fn main() -> u8 {",
      "    provide { merui.Desktop } {",
      "        if merui.Desktop.open(" + title + ") == 0 { return 1 }",
      "        defer merui.Desktop.close()",
      indent(body, 8),
      "        0",
      "    }",
      "}",
    ].join("\n");
  if (rust)
    return [
      '#[path = "../../bindings/merui.rs"]',
      "pub mod merui;",
      "use merui::*;",
      "",
      "fn main() {",
      "    // All controls stay on the main thread.",
      "    unsafe {",
      "        if mer_open(" + title + ") == 0 { return; }",
      indent(body, 8),
      "        mer_close();",
      "    }",
      "}",
    ].join("\n");
  if (cs)
    return [
      "using MerUI;",
      "",
      "if (Desktop.Open(" + title + ") == 0) return 1;",
      "try {",
      indent(body, 4),
      "}",
      "finally { Desktop.Close(); }",
      "return 0;",
    ].join("\n");
  return [
    cpp ? '#include "merui.hpp"' : '#include "merui.h"',
    "",
    cpp ? "int main() {" : "int main(void) {",
    cpp
      ? "    merui::Window app(" + title + ");"
      : "    if (!mer_open(" + title + ")) return 1;",
    indent(body, 4),
    ...(cpp ? [] : ["    mer_close();"]),
    "    return 0;",
    "}",
  ].join("\n");
}
globalThis.MerDocs = { controls, languages, paths, example };

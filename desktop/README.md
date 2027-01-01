# MerUI Desktop guide

MerUI exposes 57 controls through the [C API](include/merui.h). The Blood, Rust, C++ and C# bindings call the same functions. All commands below start in `desktop/`.

| Platform | Runtime | Build requirements |
| --- | --- | --- |
| macOS 15+ on Apple Silicon | AppKit | Xcode Command Line Tools, Make |
| Windows x64 | Qt 6 Widgets | Visual Studio 2022 Build Tools, CMake 3.21+, MSVC x64 Qt kit |
| Linux x86-64 | Qt 6 Widgets | C++17 compiler, CMake 3.21+, Qt 6.2+ development packages |

Choose the toolchain for the example you want to run. Blood examples use [Blood 0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30). Rust uses edition 2024 and C# uses .NET 10. Blood on Windows also needs LLVM with Clang and LLD.

## macOS

```sh
make blood
./build/preferences
./build/blood-demo
```

Close each window to return to the shell. The Makefile links the static archive into the Blood, C, C++ and Rust examples. It copies the dynamic library into the .NET output directory.

| Language | Build | Run |
| --- | --- | --- |
| C | `make build/c-demo` | `./build/c-demo` |
| C++ | `make build/cpp-demo` | `./build/cpp-demo` |
| Rust | `make build/rust-demo` | `./build/rust-demo` |
| C# | `make csharp` | `dotnet build/csharp/Demo.dll` |

## Linux

The following builds the shared library and both C and C++ examples on Ubuntu. Use a desktop session to open the windows.

```sh
sudo apt install build-essential cmake qt6-base-dev
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
ctest --test-dir build --output-on-failure
export LD_LIBRARY_PATH="$PWD/build${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
./build/cpp-demo
```

Use the same shell for the following optional examples.

```sh
# Blood
mkdir -p blood/lib
cp build/libmerui.so blood/lib/
blood build preferences.main -o build/preferences
./build/preferences

# Rust
rustc --edition 2024 examples/rust/main.rs -L native=build -l dylib=merui -o build/rust-demo
./build/rust-demo

# C#
dotnet build examples/csharp/Demo.csproj -o build/csharp
dotnet build/csharp/Demo.dll
```

## Windows

Open an x64 developer PowerShell. Adjust the first line for your Qt installation. Use the MSVC build of Qt.

```powershell
$env:CMAKE_PREFIX_PATH = "C:\Qt\6.8.3\msvc2022_64"
$env:PATH = "$env:CMAKE_PREFIX_PATH\bin;$PWD\build\Release;$env:PATH"
cmake -S . -B build -A x64
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\cpp-demo.exe
```

Run the language-specific commands from the same shell.

```powershell
# Blood
New-Item -ItemType Directory -Force blood/lib
Copy-Item build/Release/merui.lib blood/lib/
blood build preferences.main -o build/Release/preferences.exe
.\build\Release\preferences.exe

# Rust
rustc --edition 2024 examples/rust/main.rs -L native=build/Release -l dylib=merui -o build/rust-demo.exe
.\build\rust-demo.exe

# C#
dotnet build examples/csharp/Demo.csproj -o build/csharp
dotnet build/csharp/Demo.dll
```

For distribution, include the MerUI shared library, Qt runtime and matching platform plugin. The development commands above rely on your local Qt installation.

## Add MerUI to a Blood workspace

Build the native library for the host platform first. The [Blood package](blood/package.blood) expects the static archive on macOS, shared object on Linux or import library on Windows under `blood/lib/`. Keep the corresponding DLL or shared object available at runtime.

1. Include the `blood/` package directory as a workspace member alongside the application. See [workspace.blood](workspace.blood).
2. Add `Dep { name: "merui", allow_ffi: true }` to the application's dependencies. See [the preferences manifest](examples/preferences/package.blood).
3. In the entry point, use `provide { merui.Desktop }` and pair a successful `open` with `defer merui.Desktop.close()`. See [the full example](examples/preferences/main.blood).

## Control reference

The table uses the C names without the `mer_` prefix. Labels, field contents and choice lists are UTF-8. Creating a control returns a positive integer handle. A zero handle means creation failed.

| Operation | Behavior |
| --- | --- |
| `card(title, subtitle, style)`, `end_card()` | Group subsequent controls. Use 0 for surface, 1 for tinted or 2 for outline. An empty subtitle hides the second line. |
| `badge(text, tone)`, `banner(title, message, tone)` | Use 0 for info, 1 for success, 2 for warning or 3 for error. Include the status in the text. |
| `profile(initials, name, detail)` | Pair one or two initials with a name and supporting text. |
| `stat(title, amount, detail)` | Display a metric as preformatted text with a caption. |
| `detail(title, content)` | Show a short label and value on a single line. |
| `heading(text)`, `label(text)`, `section(text)`, `divider()` | Place a title, caption, section label or separator in the vertical layout. |
| `button(title)`, `secondary(title)` | Emit their handle on activation. |
| `input(hint)`, `password(hint)`, `search(hint)` | Single-line fields. Press Return to submit. Password masking is visual only. |
| `check(title, on)`, `toggle(title, on)` | Read the current state with `checked(id)`. |
| `slider(title, percent)`, `progress(percent)` | Accept integers from 0 through 100. Only the slider is interactive. |
| `select(title, items, index)`, `segments(items, index)` | Use a string such as `Small|Medium|Large`. Each item must be nonempty. Indices start at zero. |
| `theme(mode)` | Choose system (0), light (1) or dark (2). |
| `value(id)`, `set_value(id, value)` | Read or update numeric state. Invalid reads return −1. Programmatic writes do not emit user actions. |
| `set_text(id, text)`, `enable(id, on)` | Update a label, field, checkbox or button title, or enable an interactive control. |
| `read(id, buffer, capacity)` | Read text from an editable field. Returns UTF-8 byte count excluding NUL, or −1 on error. The buffer must have room for the terminator. |

### Group controls in a card

Inside an open window, call `mer_card` before adding the children. Call `mer_end_card` before adding another card. Opening a nested card returns zero and leaves the current group unchanged. The closing function returns one on success or zero if no card is open.

```c
if (mer_card("Design library", "Shared with 8 members", 0)) {
    mer_profile("AL", "Avery Lee", "Workspace owner");
    mer_divider();
    mer_detail("Storage", "12 GB of 20 GB");
    mer_progress(60);
    mer_toggle("Sync automatically", 1);
    mer_end_card();
}
mer_badge("Synced", 1);
```

The display controls are static. Keep the handles of interactive children to read events and update their state. [Explore all three card styles](https://hacimertgokhan.github.io/merui/#card) and switch languages to see the equivalent code.

### Event loop

Run the UI on the main thread. Call `next()` to show the window and wait for the next action. A positive return value identifies the sender. Zero means the window closed. Call `close()` to release resources before opening another window. A handle from the previous window cannot be reused.

A small C example can read a field safely with a fixed buffer.

```c
char text[256];
int32_t n = mer_read(field, text, sizeof text);
if (n >= 0 && (size_t)n < sizeof text) {
    mer_set_text(summary, text);
}
```

Blood passes a mutable byte slice to `read`. In C#, `Desktop.Read(id, buffer)` derives the capacity from the byte array.

### Current scope

One window per process at a time. Keep long operations outside the blocking UI loop. Text entry, focus and theme details follow the host toolkit. The examples hold state in memory. Windows and Linux tests use Qt's offscreen platform. A visible desktop is still useful for judging high-DPI scaling, keyboard navigation and window manager behavior.

### Dialogs, notifications and navigation

- Create a confirmation button with `mer_modal(trigger, title, message, confirm)`. Its event arrives when the dialog closes. Read `mer_value(handle)` for confirm (1), cancel (0) or unanswered (−1).
- Use `mer_toast(trigger, message)` for a two-second notice. A new notice replaces the previous one. Attach help to an existing control with `mer_tooltip(handle, message)`. It returns success and keeps the original event handle.
- Pair labels and text pages in `mer_tabs("Today|Week", "3 tasks|12 tasks", 0)` or `mer_sidebar` with the same arguments. Each label needs one page.
- Create a read-only table with `mer_table("Name|Size", "Plan|4 KB\nNotes|8 KB", 0)`. Each row must match the header width. Pipes separate columns and line feeds separate rows. These delimiters are reserved.
- Tabs, Sidebar and Table emit their handle when the selection changes. Read the zero-based index with `mer_value` or select silently with `mer_set_value`.

### Dates, commands and disclosure

- Pass a Gregorian date such as `20280229` to `mer_date_picker("Due", 20280229)` or `mer_calendar(20280229)`. Read and write dates with `mer_value` and `mer_set_value`. Years range from 1900 through 9999. Invalid dates fail without changing the selection.
- Use `mer_context_menu("Document", "Open|Rename|Duplicate")` for a click or context click, or `mer_toolbar("New|Open|Save")` for visible commands. After an event, read the zero-based action index. The initial value is −1.
- Open a transient information panel with `mer_popover("Info", "Sync", "All changes saved")`. Use `mer_accordion("Details", "Local copy", 0)` for inline disclosure. Set the last argument to 1 to start expanded. Each accordion represents one independently collapsible section.

### Pickers, grouped choices and panes

All six controls emit their handle. Use `mer_value` to read the current value and `mer_set_value` to update it silently.

| API | Value |
| --- | --- |
| `mer_color_picker("Accent", 0x3578fa)` | 24-bit sRGB without alpha |
| `mer_time_picker("Reminder", 570)` | Minutes since midnight, from 0 to 1439 |
| `mer_stepper("Copies", 1, 10, 3)` | Integer between the inclusive, nonnegative bounds |
| `mer_radio_group("Draft\|Final", 0)` | Zero-based option index |
| `mer_tree_view("Files\|Files/Notes\|Archive", 1)` | Index in the original path list, independent of expansion. Use unique paths and list parents before children. |
| `mer_split_view("Notes", "Preview", 40)` | Left pane width from 15 to 85 percent. Both panes display plain text. |

### Commands, files and loading states

- `mer_command_palette("Commands", "New|Open|Export")` opens with a click or Command-K on macOS and Ctrl-K on Windows and Linux. Filter, use the arrow keys, then press Enter. The event reports the original zero-based command index through `mer_value`. It starts at −1.
- `mer_breadcrumb("Library|Design|Icons", 2)` selects a zero-based path segment. `mer_pagination(12, 1)` starts on page 1 of 12. Both support silent changes with `mer_set_value`.
- `mer_file_picker("Choose file")` returns a button handle. On selection, query `mer_read(handle, NULL, 0)` for the UTF-8 path length and allocate one extra byte for the terminator. Canceling keeps the previous selection and emits no event. MerUI does not read the file contents.
- Show a placeholder with `mer_skeleton(3, 1)` or `mer_spinner("Syncing", 1)`. A skeleton accepts 1 through 12 lines. Call `mer_set_value(handle, 0)` to stop and hide either indicator or pass 1 to restart it. Keep the GUI event loop responsive while work runs.

### People, input and data

- `mer_avatar("AL", 0)` displays initials. Tones 0 through 3 select blue, green, orange and red.
- `mer_tag_input("Add tag", "Design|Desktop")` starts with two tags. Pass an empty string to start blank. Use `mer_read` for the pipe-separated list and `mer_set_text` to replace it.
- `mer_combobox("Language", "Blood|Rust|C", 0)` supports completion and custom text. Read the text with `mer_read`. The value is the matching index or −1 for a custom entry.
- `mer_notification_center("Inbox", "Export ready|New comment")` marks a notification as read when selected. `mer_drawer("Browse", "Library", "Recent|Shared")` opens a side panel. Both emit a handle when you select an item. Read the zero-based index with `mer_value`. Closing without choosing leaves the last result unchanged.
- `mer_data_grid("Name|Size", "Draft|2\nNotes|12", 0)` uses the same row format as Table. Sort the read-only grid by column header. Selection uses the original row index even after sorting.

### Window controls and images

- `mer_menu_bar("File|New|Open\nView|Zoom in|Zoom out")` creates an in-window menu. Each line starts with a menu name. Commands are numbered from zero across all groups, excluding headings. Read the last command with `mer_value`. The initial value is −1.
- `mer_status_bar("Saved", "3 files")` displays a message and trailing detail. Change the leading message with `mer_set_text`.
- `mer_list_view("Personal|Shared|Archive", 0)` and `mer_timeline("Draft|Review|Published", 1)` return the selected index through `mer_value`. Earlier timeline steps show as complete.
- `mer_carousel("../docs/alpine.jpg|../docs/dusk.jpg", 0)` wraps from the last slide to the first. All images load when the control is created. Missing or unreadable files return a zero handle.
- `mer_image_viewer("../docs/lunar.jpg", 100)` fits the image at 100%. Zoom up to 300% and scroll to inspect the details. Use `mer_set_value` to update the zoom or carousel index without emitting an event.

Run the image examples from the `desktop` directory, or substitute your own local image paths. The sample images are [Alpine](../docs/alpine.jpg), [Dusk](../docs/dusk.jpg) and [Lunar](../docs/lunar.jpg).

# MerUI Desktop

Native desktop controls for Blood, Rust, C, C++ and C#. The first backend uses AppKit on Apple Silicon running macOS 15 or later. The examples share the same window, widgets and event loop through [one C interface](include/merui.h).

<img src="checklist.png" width="460" alt="Release checklist with two selected options, a progress bar and an enabled Prepare build button">

## Start with Blood

Install Xcode Command Line Tools and [Blood 0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30). From the repository root, run the following commands.

```sh
cd desktop
make blood
./build/blood-demo
```

Select both checks to enable the button. The example updates local state only. Close the window to exit.

The [library](blood/) and [checklist](examples/blood/) are separate workspace packages. Use `make blood/lib/libmerui.a` to build the native archive. Add the library directory to your Blood workspace and declare `Dep { name: "merui", allow_ffi: true }` in your application package. The archive must stay under the library's `lib/` directory.

```blood
namespace hello

pub fn main() -> u8 {
    provide { merui.Desktop } {
        if merui.Desktop.open(c"Hello") == 0 { return 1 }
        defer merui.Desktop.close()
        let _title = merui.Desktop.heading(c"Welcome to MerUI")
        let done = merui.Desktop.button(c"Done")
        loop {
            let id = merui.Desktop.next()
            if id == 0 || id == done { break }
        }
        0
    }
}
```

## Other languages

Run these commands from `desktop/`. Each example can be built independently.

| Interface | Build | Run |
| --- | --- | --- |
| [C11](examples/c/main.c) | `make build/c-demo` | `./build/c-demo` |
| [C++17](examples/cpp/main.cpp) | `make build/cpp-demo` | `./build/cpp-demo` |
| [Rust 2024](examples/rust/main.rs) | `make build/rust-demo` | `./build/rust-demo` |
| [C# / .NET 10](examples/csharp/Program.cs) | `make csharp` | `dotnet build/csharp/Demo.dll` |

The C++ wrapper owns the window. Rust exposes raw FFI declarations. C# loads the dynamic library from the demo output folder. Blood, C, C++ and Rust link the static archive.

## Control contract

Call the API on the main thread. Strings are UTF-8, NUL-terminated and copied immediately. The runtime owns controls until close. Creating a widget returns a positive handle or zero on failure.

| Operation | Behavior |
| --- | --- |
| `heading`, `label`, `divider` | Add vertically stacked text or a separator. |
| `button`, `check` | Return a control ID. Read checkbox state with `checked`. |
| `progress`, `set_progress` | Accept integer percentages from 0 through 100. |
| `set_text`, `enable` | Update text or toggle an action's availability. |
| `next` | Show the window and block until an action returns its ID or the window closes with zero. |
| `close` | Release all controls. IDs from earlier windows are invalid. |

The preview supports one window and a fixed-width vertical layout. Long-running work blocks event handling. Linux and Windows backends, text editing and multi-window layouts are outside this preview.

## Checks

`make test` builds every binding and checks ABI version 1 without opening a window. `make gui-test` needs a logged-in macOS desktop and exercises clicks, disabled controls, invalid updates, close events and stale IDs. Use `MERUI_SNAPSHOT=1 make gui-test` to refresh the screenshot from the test window.

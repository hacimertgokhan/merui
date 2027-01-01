<h1 align="center">MerUI</h1>
<p align="center"><strong>Build desktop interfaces in Blood, Rust, C, C++ and C#.</strong></p>

<p align="center">
  <a href="https://github.com/hacimertgokhan/merui/actions/workflows/desktop.yml"><img alt="macOS checks" src="https://github.com/hacimertgokhan/merui/actions/workflows/desktop.yml/badge.svg?branch=main"></a>
  <a href="https://github.com/hacimertgokhan/merui/actions/workflows/portable.yml"><img alt="Windows and Linux checks" src="https://github.com/hacimertgokhan/merui/actions/workflows/portable.yml/badge.svg?branch=main"></a>
</p>

<p align="center">
  <a href="https://hacimertgokhan.github.io/merui/">Live documentation</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#components">Components</a> ·
  <a href="desktop/README.md">Platform guide</a> ·
  <a href="desktop/examples/">Examples</a> ·
  <a href="desktop/include/merui.h">C API</a>
</p>

<p align="center">
  <img src="desktop/light.png" width="48%" alt="Light workspace preferences with a text size menu, zoom slider and switches">
  <img src="desktop/dark.png" width="48%" alt="The same preferences window in dark mode">
</p>

MerUI is a desktop UI kit for small utilities, settings windows and interactive tools. It uses AppKit on macOS and Qt 6 Widgets on Windows and Linux. All five language bindings share a C interface for creating controls, reading values and responding to user actions.

The screenshots show the macOS controls in light and dark mode. Try the [workspace preferences example](desktop/examples/preferences/main.blood) to switch themes, review the selected settings and restore defaults.

## Quick start

Clone the repository and enter the desktop project.

```sh
git clone https://github.com/hacimertgokhan/merui.git
cd merui/desktop
```

### macOS

On Apple Silicon with macOS 15+, Xcode Command Line Tools and [Blood 0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30), build the preferences and checklist examples.

```sh
make blood
./build/preferences
```

### Linux

With CMake 3.21+, a C++17 compiler and Qt 6 Widgets installed, build and run the C++ example. On Ubuntu, install the prerequisites with `sudo apt install build-essential cmake qt6-base-dev`.

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
./build/cpp-demo
```

### Windows

Use a Visual Studio x64 developer shell with CMake and Qt 6 for MSVC. Set `CMAKE_PREFIX_PATH` to the Qt kit directory and put its `bin` directory on `PATH`.

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release
.\build\Release\cpp-demo.exe
```

See the [platform guide](desktop/README.md) for Blood, Rust and .NET builds on Windows and Linux.

## Components

[Try all 39 components](https://hacimertgokhan.github.io/merui/) in your browser. Select a language, adjust a control and copy a snippet or a full program. The [setup guide](https://hacimertgokhan.github.io/merui/#start) provides build commands for your platform.

| Purpose | Controls |
| --- | --- |
| Layout and display | [Card](https://hacimertgokhan.github.io/merui/#card), badge, profile, banner, stat card, detail row |
| Structure | Heading, label, section header, divider |
| Text entry | Text field, password field, search field |
| Actions | Primary button, secondary button |
| Selection | Checkbox, toggle switch, dropdown, segmented control |
| Numeric values | Slider, progress bar |

Select the system appearance or choose a light or dark theme for each window. Widget creation order determines the vertical layout. Long forms scroll automatically.

### Cards and status messages

[Try the card builder](https://hacimertgokhan.github.io/merui/#card) to switch between surface, tinted and outline styles. A card can contain other controls. For example, place a profile, storage summary, progress bar and sync switch inside a single card. Each child keeps its own event handle.

<p align="center">
  <img src="desktop/cards-light.png" width="46%" alt="Workspace card, sync badge, file activity metric and renewal banner in light mode">
  <img src="desktop/cards-dark.png" width="46%" alt="The same workspace components in dark mode">
</p>

## A working window in Blood

```blood
namespace hello

pub fn main() -> u8 {
    provide { merui.Desktop } {
        if merui.Desktop.open(c"Preferences") == 0 { return 1 }
        defer merui.Desktop.close()
        let _title = merui.Desktop.heading(c"Appearance")
        let mode = merui.Desktop.segments(c"System|Light|Dark", 0)
        let done = merui.Desktop.button(c"Done")
        loop {
            let event = merui.Desktop.next()
            if event == 0 || event == done { break }
            if event == mode {
                let _changed = merui.Desktop.theme(merui.Desktop.value(mode))
            }
        }
        0
    }
}
```

## Language examples

| Language | Example | Integration |
| --- | --- | --- |
| Blood | [Preferences](desktop/examples/preferences/main.blood) and [release checklist](desktop/examples/blood/main.blood) | [Desktop service](desktop/blood/merui.blood) |
| Rust | [Reading progress](desktop/examples/rust/main.rs) | [FFI declarations](desktop/bindings/merui.rs) |
| C | [Session controls](desktop/examples/c/main.c) | [Public header](desktop/include/merui.h) |
| C++ | [Notifications](desktop/examples/cpp/main.cpp) | [Window wrapper](desktop/include/merui.hpp) |
| C# | [Editor preferences](desktop/examples/csharp/Program.cs) | [.NET bindings](desktop/bindings/MerUI.cs) |

## Project status

This preview supports one window at a time on the main thread. It uses a vertical layout, with platform-specific rendering and keyboard behavior. The Windows Blood toolchain is experimental. The [web archive](legacy/web/) preserves the earlier Vue and Nuxt project separately.

[Contribute](CONTRIBUTING.md) · [Report an issue](https://github.com/hacimertgokhan/merui/issues/new) · [View builds](https://github.com/hacimertgokhan/merui/actions)

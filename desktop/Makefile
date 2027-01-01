export MACOSX_DEPLOYMENT_TARGET := 15.0
export DOTNET_CLI_TELEMETRY_OPTOUT := 1
CFLAGS := -Wall -Wextra -Werror -Iinclude
NATIVE := blood/lib/libmerui.a
LINK := $(NATIVE) -framework AppKit
.PHONY: all blood test gui-test csharp
all: blood build/c-demo build/cpp-demo build/rust-demo csharp

build/merui.o: native/macos.m include/merui.h
	mkdir -p build
	clang $(CFLAGS) -fobjc-arc -c $< -o $@

$(NATIVE): build/merui.o
	mkdir -p blood/lib
	ar rcs $@ $<

build/libmerui.dylib: build/merui.o
	clang -dynamiclib $< -framework AppKit -install_name @rpath/libmerui.dylib -o $@

blood: $(NATIVE)
	blood check && blood lint && blood build checklist.main -o build/blood-demo
	blood build preferences.main -o build/preferences

build/c-demo: examples/c/main.c $(NATIVE)
	clang -std=c11 $(CFLAGS) $< $(LINK) -o $@

build/cpp-demo: examples/cpp/main.cpp include/merui.hpp $(NATIVE)
	clang++ -std=c++17 $(CFLAGS) $< $(LINK) -o $@

build/rust-demo: examples/rust/main.rs bindings/merui.rs $(NATIVE)
	rustc --edition 2024 $< -L native=blood/lib -l static=merui -l framework=AppKit -l objc -o $@

csharp: build/libmerui.dylib
	dotnet build examples/csharp/Demo.csproj -o build/csharp

test: all
	blood test
	build/c-demo --smoke
	build/cpp-demo --smoke
	build/rust-demo --smoke
	dotnet build/csharp/Demo.dll --smoke

gui-test: $(NATIVE)
	clang $(CFLAGS) -fobjc-arc tests/window.m $(LINK) -o build/window-test
	build/window-test

.PHONY: previews
previews: $(NATIVE)
	clang $(CFLAGS) -fobjc-arc tests/preview.m $(LINK) -o build/preview
	build/preview

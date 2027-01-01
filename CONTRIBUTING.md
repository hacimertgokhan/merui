# Contributing to MerUI

Work in `desktop/`. New contributions, code comments, examples and documentation should be in English. The former Nuxt project is archived under `legacy/web/`.

## Change a control

1. Define the behavior in [the C interface](desktop/include/merui.h). Preserve existing signatures and return conventions.
2. Implement the same behavior in AppKit and Qt. Keep labels accessible and preserve keyboard interaction, focus indicators and both appearances.
3. Update the Blood, Rust, C++ and C# bindings. Include an example or a small test that demonstrates the change.
4. Add shared assertions to [controls.h](desktop/tests/controls.h). Use the platform harnesses for event delivery tests.

## Verify your change

- On macOS, run `make test` for all five bindings. Run `make gui-test` in a logged-in session for actual window events. Use `make previews` to regenerate the native light and dark screenshots.
- On Linux or Windows, follow the [platform build guide](desktop/README.md) and run CTest. The Qt test uses an offscreen window.
- For a visual change, compare both themes and check labels, overflow and keyboard focus. Include the platform and compiler versions in the pull request.

Report a reproducible problem with a small example, expected result and actual behavior. Keep personal data, access tokens and private screenshots out of public reports.

## Documentation site

The [documentation site](https://hacimertgokhan.github.io/merui/) is served from `docs/` on the main branch. Open `docs/index.html` locally or run `python3 -m http.server 8000 --directory docs`. No bundler or dependency installation is required.

For new controls, update the metadata and code templates in `docs/catalog.js` and the browser preview in `docs/app.js`. Run `node tests/docs.cjs` from the repository root to check example coverage. Compile changed programs in a copy of the corresponding native example and check keyboard and touch interaction in both themes.

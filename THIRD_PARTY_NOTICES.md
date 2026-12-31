# Third-party notices

VORTEX is being designed as a multi-component browser. Original VORTEX code is
covered by the Mozilla Public License 2.0; this does **not** relicense Chromium
or its dependencies.

## Current inventory

| Component | Source | License / notice |
| --- | --- | --- |
| Chromium | <https://chromium.googlesource.com/chromium/src> | Chromium's BSD-style license and bundled third-party notices; see the selected source revision. |
| depot_tools | <https://chromium.googlesource.com/chromium/tools/depot_tools> | depot_tools' own license and notices; build tooling is not relicensed by VORTEX. |
| Rust toolchain and crates | To be recorded when the Phase 3 workspace is created | Each dependency retains its own license; maintain an inventory before release. |
| Android SDK / NDK and other build dependencies | Downloaded by Chromium's official hooks | Retain the notices supplied by each component. |

No Chromium source tree, Android SDK, or other third-party binary distribution
is included in this initial scaffold. The pinned Chromium and `depot_tools`
revisions are recorded in `chromium/version/baseline.json`.

## Required before a public binary release

1. Generate a complete dependency inventory from the actual build, including
   Chromium's `third_party` notices and Rust crate licenses.
2. Include required license texts and attribution in source and binary
   distributions.
3. Review trademark obligations. Do not use Google Chrome or Vivaldi branding,
   logos, or proprietary assets.
4. Verify that all bundled components permit the intended distribution model.
   This engineering document is not legal advice.

## Selected source references

- Chromium baseline: <https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5>
- Chromium license information: <https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/LICENSE>
- Chromium third-party notices: <https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/third_party>
- MPL-2.0: <https://www.mozilla.org/en-US/MPL/2.0/>

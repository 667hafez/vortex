# Chromium integration

VORTEX tracks a maintained Chromium fork through small, reviewable patches and
pinned revision metadata. The full Chromium source checkout and its dependencies
are managed separately with `depot_tools`; they are not vendored here.

- Current proposed baseline: `chromium/version/baseline.json`.
- Phase 1 runbook: `../docs/build/phase-1-windows-android.md`.
- Baseline decision: `../docs/adr/0001-chromium-baseline.md`.
- `patches/` and `scripts/` will contain VORTEX-owned changes in later phases.

Do not edit generated files or vendored dependencies unless Chromium's build
requires it. Preserve Chromium's process model, sandboxing, and extension
security boundaries.

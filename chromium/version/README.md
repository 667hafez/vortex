# Chromium version metadata

`baseline.json` is the machine-readable record for the proposed Phase 1 source
and tool pins. It is intentionally marked `proposed-not-build-verified` until a
real host build succeeds.

When updating the baseline:

1. Select a supported upstream Chromium revision and review security changes.
2. Record the exact tag, commit, and `chrome/VERSION` values.
3. Select a compatible `depot_tools` revision using Chromium's old-revision
   guidance; do not guess compiler or Android SDK versions.
4. Update the ADR and build runbook.
5. Build and test both targets, then record host-specific validation evidence.
6. Never commit Chromium's source tree, build outputs, or downloaded SDKs.

# VORTEX

VORTEX is an independent, open-source browser built on a maintained Chromium
fork. It combines a Rust application core with platform-specific browser
integrations.

> **Current status:** Phase 0 foundation scaffold and Phase 1 build preparation.
> No VORTEX browser binary, branded shell, Rust integration, or browser feature
> is claimed yet. See [the phase status](docs/phase-0-1-status.md).

## Current owner-directed scope

- **Android (arm64), first:** unmodified Chromium APK proof of build, followed by
  a branded VORTEX APK.
- **Windows PC (x64), next:** browser executable (`chrome.exe`) and, later, a
  validated installer executable.
- **Language boundary:** Rust implements VORTEX-owned application logic;
  Chromium's engine and browser internals remain C++ and are not rewritten in
  Rust.
- **Linux is not a product target for this effort.** Android still needs a
  Linux/CI build host under the current Chromium architecture.

Read [CURRENT_SCOPE.md](CURRENT_SCOPE.md) and
[ADR 0002](docs/adr/0002-windows-android-scope.md) for the scope override.
The original [ARCHITECTURE.md](ARCHITECTURE.md) remains the initial blueprint.

## Product goals

- Preserve Chromium's rendering, sandboxing, networking, and extension model.
- Share VORTEX-owned product logic and settings where practical.
- Provide a polished, customizable, Vivaldi-inspired experience without copying
  proprietary code or assets.
- Keep Chromium security updates and extension compatibility ahead of feature
  scope.
- Use MPL-2.0 for original VORTEX code; Chromium and third-party components
  retain their own licenses.

## Confirmed starting decisions

- Project name: **VORTEX**.
- GitHub repository: **public [`667hafez/vortex`](https://github.com/667hafez/vortex)**.
  It was created through GitHub CLI device authorization; no token is stored in
  the workspace.
- Build order and proof-of-build targets:
  1. Android arm64 (`chrome_public_apk`, producing an APK) first.
  2. Windows x64 desktop (`chrome`, producing `chrome.exe`) next.
- Proposed Chromium baseline: **159.0.8154.112**, commit
  `320e043c27115e490236803d38a3bac84239eff5`.
- Compatible `depot_tools` revision:
  `4f03b64de807e57fa0c1168cb3e272237bc21511`.

These are recorded in [chromium/version/baseline.json](chromium/version/baseline.json).
The baseline is pinned, but **not build-verified** yet.

## Documentation

- [Current scope and storage constraint](CURRENT_SCOPE.md)
- [Phase 0 and Phase 1 status](docs/phase-0-1-status.md)
- [Phase 1 Windows and Android build runbook](docs/build/phase-1-windows-android.md)
- [GitHub setup and CI considerations](docs/governance/github-setup.md)
- [Contributing](CONTRIBUTING.md)
- [Security reporting](SECURITY.md)
- [Third-party notices](THIRD_PARTY_NOTICES.md)

## Storage and build status

This session has a **1024 MB storage limit**. The scaffold is intentionally
small; do not fetch Chromium, Android SDKs, or build outputs into it. Use an
external build machine or CI runner. The current workspace is not a build host,
and no APK, EXE, or installer has been produced.

## License

Original VORTEX files are available under the [Mozilla Public License 2.0](LICENSE).
Chromium and all bundled dependencies retain their respective licenses and
notices. This document is an engineering plan, not legal advice.

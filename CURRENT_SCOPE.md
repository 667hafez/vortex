# Current scope

Owner direction: 2026-12-31

## Product targets and build order

1. **Android (arm64), first:** produce an unmodified Chromium APK through
   `chrome_public_apk`, then produce a branded VORTEX APK in Phase 2.
2. **Windows PC (x64), next:** produce a Windows browser executable
   (`chrome.exe`) and, when packaging is validated, a Windows installer
   executable through Chromium's `mini_installer` target.

Linux is **not a product target for this effort**. The original
`ARCHITECTURE.md` is retained as the initial blueprint; this document and ADR
0002 supersede its initial platform-target choices where they conflict.

**Language boundary:** VORTEX is Chromium-based and uses **Rust for
VORTEX-owned application logic**. Chromium's rendering engine and browser
internals remain C++; they are not rewritten in Rust. A narrow, validated C ABI
connects the Rust application core to Chromium while preserving Chromium's
process and sandbox boundaries.

The current proof-of-build artifacts are unmodified Chromium artifacts, not a
branded VORTEX browser or a release package. A Windows `chrome.exe` is a program
binary; an installer `.exe` is a separate packaging artifact and must not be
claimed until `mini_installer` or another installer flow has actually succeeded.

## Build hosts and storage

- Windows builds require a suitable Windows x64 machine.
- Android Chromium builds require a Linux x86_64 build host or CI runner under
  the current architecture. Linux is only an Android build host here, not a
  Linux product target.
- This session has a **1024 MB storage limit**. Do not fetch Chromium, depot_tools
  dependencies, Android SDKs, or build outputs into this workspace. Use an
  external build machine or CI runner with the resources required by the pinned
  official instructions.
- The VORTEX scaffold itself is documentation and small scripts/metadata only.

## GitHub

GitHub was unavailable as a connector, so GitHub CLI device authorization was
used instead. The public repository `667hafez/vortex` has been created and the
initial scaffold pushed. Authentication credentials are kept outside the
workspace and are not printed or committed. GitHub is a repository/CI platform,
not an APK or EXE build SDK. GitHub Actions may be evaluated for hosted or
self-hosted builds; runner capacity and Chromium's large checkout/build
requirements must be verified first.

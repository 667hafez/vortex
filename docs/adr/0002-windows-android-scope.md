# ADR 0002: Focus initial proof-of-build on Windows PC and Android

- Status: accepted owner direction; build validation pending
- Date: 2026-12-31

## Context

ADR 0001 initially selected a Linux desktop proof-of-build. The owner has now
requested a narrower effort: Windows PC (`exe`) and Android (`apk`), with Linux
removed as a product target. The owner also specified a 1024 MB storage limit
for this session and asked whether GitHub could simplify artifact creation.

## Decision

1. Supersede ADR 0001's Linux desktop product target for the current effort.
2. Target Windows x64 and Android arm64.
3. Treat Windows `chrome.exe` and Android `chrome_public_apk` as unmodified
   Chromium proof-of-build artifacts. Treat a Windows installer `.exe` as a
   separate packaging milestone requiring `mini_installer` or another validated
   installer flow.
4. Keep Linux only as the required build host for Android Chromium; do not add a
   Linux product target.
5. Do not fetch or build Chromium in this session. Use an external Windows
   machine, an Android Linux build host, or appropriately sized CI runners.
6. Retain the `.112` source pin as a common baseline: the official Android
   release identifies `159.0.8154.112`, and the desktop update lists `.112/.113`
   for Windows/Mac. This is a source selection, not a Linux product target.
7. Use GitHub CLI device authorization when the connector is unavailable. After
   the initial repository setup, evaluate GitHub Actions for build orchestration
   and artifact upload; GitHub itself does not supply the Android or Windows
   build SDKs.

## Consequences

- The baseline metadata and current build documentation must use Windows and
  Android targets.
- Windows requires the toolchain and SDK versions specified by the pinned
  Chromium Windows instructions, including Visual Studio 2026 and the Windows
  SDK; these must be validated on the build machine.
- Android still needs a Linux/CI build host and Android dependencies fetched by
  Chromium's official hooks.
- A 1024 MB session cannot hold a Chromium checkout and build. The external
  build host's storage requirements are separate from this session's limit.
- No VORTEX branding, installer release, or extension compatibility is implied.

## References

- [ADR 0001: initial Chromium and depot_tools baseline](0001-chromium-baseline.md)
- [Current scope](../../CURRENT_SCOPE.md)
- [Pinned Windows build instructions](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/windows_build_instructions.md)
- [Pinned Android build instructions](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/android_build_instructions.md)

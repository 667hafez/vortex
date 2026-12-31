# Android platform

Phase 1 targets an unmodified Android arm64 `chrome_public_apk` build. The APK
is built on a Linux x86_64 build host or CI runner under the current
architecture; Linux is not a product target. See
`../../docs/build/phase-1-windows-android.md`.

Android integration must preserve native lifecycle, accessibility, intents,
downloads, and system integration. Extension support is a later, high-risk
workstream; a successful Chromium Android build does not imply compatibility
with every desktop extension API.

No Android application sources, SDK, or build artifacts are included in this
initial scaffold. The session storage limit is 1024 MB, so dependencies and
build outputs must remain on an external build host.

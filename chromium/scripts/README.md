# Build scripts

- `build-android-ci.sh`: Android-first CI helper for a suitable external
  self-hosted Linux x86_64 runner. It reads the pinned baseline, checks host
  resources, builds unmodified Chromium's `chrome_public_apk`, and writes APK
  hashes and build metadata.

The helper refuses to run unless `VORTEX_ALLOW_ANDROID_BUILD=1` and an external
`VORTEX_ANDROID_BUILD_ROOT` are explicitly provided. The workflow is
`.github/workflows/android-apk.yml`; it is manual-only and waits for a runner
labeled `vortex-android`.

No Windows helper is enabled yet. Windows remains the subsequent product target.

# ADR 0003: Build the Android APK before Windows

- Status: accepted owner direction; workflow prepared, awaiting self-hosted runner
- Date: 2026-12-31

## Context

The owner wants the project started through GitHub and the **APK produced first**,
followed by the Windows PC version. The session has a 1024 MB storage limit, so
the build cannot run in the agent workspace. GitHub's standard hosted Linux
runner has insufficient disk for Chromium, and larger GitHub-hosted runners
would require separate eligibility, payment, and authorization.

## Decision

1. Prioritize Android arm64 over Windows x64.
2. Use a **self-hosted Linux x86_64 runner** selected and registered by the
   owner through GitHub's secure runner-registration flow.
3. First build unmodified Chromium with `chrome_public_apk` as the Phase 1 proof
   of build. Then produce a branded VORTEX Android APK in Phase 2.
4. Add a manual-only GitHub Actions workflow targeting the self-hosted labels
   `self-hosted`, `linux`, `x64`, and `vortex-android`.
5. Do not trigger the workflow until the owner confirms the runner is online.
   Do not paste runner registration tokens or other credentials into chat.
6. Keep Windows x64 as the subsequent product target; no Windows build is
   claimed by the Android workflow.

## Consequences

- The workflow is ready but cannot produce an APK until a suitable runner is
  registered and online.
- The runner needs sufficient RAM, disk, network, and dependency-installation
  privileges; the helper fails fast instead of attempting an under-resourced
  build.
- The first APK is unmodified Chromium, not a branded VORTEX application or a
  release artifact.
- GitHub Actions remains read-only by default and no paid infrastructure is
  enabled.

## References

- [Android self-hosted runner instructions](../build/android-self-hosted-runner.md)
- [Android workflow](../../.github/workflows/android-apk.yml)
- [Current scope](../../CURRENT_SCOPE.md)

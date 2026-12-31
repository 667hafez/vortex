# Build documentation

- [Android APK first: self-hosted runner](android-self-hosted-runner.md)
- [Phase 1 Windows PC and Android proof of build](phase-1-windows-android.md)
- [Current scope and storage constraint](../../CURRENT_SCOPE.md)
- [Chromium baseline metadata](../../chromium/version/baseline.json)

Build outputs, source checkouts, `depot_tools`, Android SDKs, and local profiles
are not tracked in the VORTEX repository. The session has a 1024 MB storage
limit, so builds must use external machines or suitably sized CI runners.
No validation report or binary artifact exists yet.

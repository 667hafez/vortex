# ADR 0001: Pin the initial Chromium and depot_tools baseline

- Status: superseded for current product scope by ADR 0002; build validation pending
- Date: 2026-12-31
- Owners: VORTEX project maintainers

## Context

Phase 1 requires reproducible, unmodified Chromium proof-of-build artifacts for
one desktop target and Android. The architecture requires an exact Chromium
revision and forbids guessing toolchain versions. A moving `main` checkout would
make the result difficult to reproduce and could mix unrelated changes into the
proof of build.

## Decision

1. Pin Chromium tag `159.0.8154.112` to commit
   `320e043c27115e490236803d38a3bac84239eff5`.
2. Pin `depot_tools` to commit
   `4f03b64de807e57fa0c1168cb3e272237bc21511`, selected as the latest
   `origin/main` commit before the Chromium commit timestamp using Chromium's
   `docs/building_old_revisions.md` procedure.
3. Set `DEPOT_TOOLS_UPDATE=0` for this checkout so `gclient` cannot silently
   advance `depot_tools`.
4. Prove two targets from a clean, unmodified checkout on one x86_64 Linux host:
   - Linux x86_64: GN `target_os="linux"`, `target_cpu="x64"`, target `chrome`.
   - Android arm64: GN `target_os="android"`, `target_cpu="arm64"`, target
     `chrome_public_apk`.
5. Keep Linux and Android output in separate directories (`out/Linux` and
   `out/Android`) and leave Chromium sandboxing enabled.

## Rationale

The selected Chromium tag matches the official Linux stable release line dated
2026-12-17 and its `chrome/VERSION` file contains `MAJOR=159`, `MINOR=0`,
`BUILD=8154`, and `PATCH=112`. Pinning both the source and the compatible
`depot_tools` revision makes the build inputs traceable. Separate output
directories isolate desktop and Android configuration.

## Consequences

- The build host needs at least 100 GB free disk and sufficient RAM; the
  pinned official instructions recommend more than 16 GB RAM.
- Android dependencies are fetched by Chromium's official hooks; no Android SDK
  versions are guessed in this repository.
- The baseline is not yet build-verified. Both targets and the actual toolchain
  must be validated before Phase 1 can be marked complete.
- This is a proposed proof-of-build baseline, not a claim that it is the newest
  stable update on the selection date or a permanent support promise. A later
  security update requires a new reviewed baseline and regression test run.
- Windows x64 remains a later platform target. Android extension compatibility
  is not implied by a successful Android browser build.

## Validation required

- Confirm the checkout's `HEAD` and `chrome/VERSION` match the pin.
- Record the actual `depot_tools`, GN, Ninja/Siso, compiler, Python, Android SDK,
  and host versions from the build machine.
- Build `chrome` and `chrome_public_apk` from the clean pinned checkout.
- Save artifact paths, hashes, commands, and any failures in a host-specific
  validation report under `docs/build/validation/`.

## References

- [Chromium baseline](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5)
- [Chromium Android build instructions at the pinned revision](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/android_build_instructions.md)
- [Chromium Linux build instructions at the pinned revision](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/linux/build_instructions.md)
- [Chromium old-revision procedure at the pinned revision](https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/building_old_revisions.md)
- [Chrome stable release evidence](https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01147941507.html)

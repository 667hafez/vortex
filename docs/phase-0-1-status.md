# Phase 0 and Phase 1 status

Updated: 2026-12-31 — **Android APK first, Windows PC next**

## Current scope and repository

- Build order: **Android arm64 (`apk`) first**, then **Windows PC x64 (`exe`)**.
- Linux is not a product target. It remains only the required build host for
  Android Chromium under the current architecture.
- VORTEX uses **Rust for VORTEX-owned application logic**; Chromium's engine
  and browser internals remain C++ behind a narrow, validated C ABI.
- Session storage limit: **1024 MB**. No Chromium checkout or build was performed
  in this workspace.
- Public repository: **https://github.com/667hafez/vortex** — created and initial
  scaffold pushed through GitHub CLI device authorization.
- Authentication credentials are kept outside the workspace and were not printed
  or committed.

## Phase 0 — Project foundation

| Item | Status |
| --- | --- |
| Confirm project name VORTEX | Complete — owner selected VORTEX. |
| Create public repository `vortex` | Complete — `667hafez/vortex`. |
| Upload architecture and build documentation | Complete — initial scaffold pushed to `main`. |
| Add MPL-2.0 license and third-party notices | Complete. |
| Add contribution, security, and code-of-conduct files | Complete; private vulnerability reporting is enabled. |
| Add issue templates and labels | Complete — templates uploaded and initial labels applied. |
| Establish branch protection | Complete — `main` requires pull-request review for contributors, conversation resolution, and no force pushes/deletions; admin bypass remains allowed. |
| Establish CI permissions | Complete — Actions default token permission is `read`; workflow approval of pull-request reviews is disabled. |
| Enable private vulnerability reporting | Complete. |

**Phase 0 repository foundation is established.** The owner should still review
the private code-of-conduct reporting contact before accepting public
contributions.

## Phase 1 — Chromium proof of build, Android first

| Item | Status |
| --- | --- |
| Pin a Chromium revision | Complete as a proposed pin: `159.0.8154.112` at `320e043c27115e490236803d38a3bac84239eff5`. |
| Pin compatible `depot_tools` | Complete as a proposed pin: `4f03b64de807e57fa0c1168cb3e272237bc21511`. |
| Select build order | Complete: Android APK first, Windows PC next; Linux product target removed. |
| Prepare Android CI | Complete on GitHub — manual workflow and build helper pushed; **not triggered**. |
| Register self-hosted Android runner | Pending owner setup — workflow requires `self-hosted`, `linux`, `x64`, and `vortex-android` labels. |
| Document build steps and resource requirements | Complete in the Android runner guide and combined runbook; actual host versions remain to be recorded. |
| Build unmodified Chromium on a suitable external machine | Not run; no suitable runner is registered yet. |
| Produce an unmodified Chromium Android APK | Not produced; first APK goal. |
| Produce a branded VORTEX Android APK | Later Phase 2 goal. |
| Produce a Windows `chrome.exe` | Later goal; not produced. |
| Produce a Windows installer `.exe` | Separate later packaging goal; not produced. |
| Record host-specific validation and artifact hashes | Not produced. |

**Phase 1 exit condition is not met yet:** the Android unmodified target must
build first on the self-hosted runner and have a validation report. Windows
follows afterward. A Windows installer `.exe` is an additional packaging goal.

## Next actions

1. Register the external Linux runner through GitHub's secure runner-registration
   flow and add the `vortex-android` label. Do not paste its registration token
   into chat.
2. Start **Actions → Android APK proof of build → Run workflow** after the runner
   is online.
3. Download and validate the unmodified Chromium APK artifact, then proceed to
   VORTEX branding and the Windows target.

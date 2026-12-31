# Phase 0 and Phase 1 status

Updated: 2026-12-31 — owner scope revised to Windows PC and Android

## Current scope and repository

- Product targets: **Windows PC x64 (`exe`)** and **Android arm64 (`apk`)**.
- Linux is not a product target. It remains only the required build host for
  Android Chromium under the current architecture.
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
| Establish branch protection | Complete — `main` requires pull-request review, conversation resolution, and no force pushes/deletions. |
| Establish CI permissions | Complete — Actions default token permission is `read`; workflow approval of pull-request reviews is disabled. |
| Enable private vulnerability reporting | Complete. |

**Phase 0 repository foundation is established.** The owner should still review
the private code-of-conduct reporting contact before accepting public
contributions. No Chromium build workflow is enabled.

## Phase 1 — Chromium proof of build

| Item | Status |
| --- | --- |
| Pin a Chromium revision | Complete as a proposed pin: `159.0.8154.112` at `320e043c27115e490236803d38a3bac84239eff5`. |
| Pin compatible `depot_tools` | Complete as a proposed pin: `4f03b64de807e57fa0c1168cb3e272237bc21511`. |
| Select product targets | Complete: Windows x64 and Android arm64; Linux product target removed. |
| Document build steps and resource requirements | Complete in the Windows/Android runbook; actual host versions remain to be recorded. |
| Build unmodified Chromium on suitable external machines | Not run; this session cannot hold the required checkout/build. |
| Produce a Windows `chrome.exe` | Not produced. |
| Produce a Windows installer `.exe` | Not produced; requires a separate validated packaging step. |
| Produce an Android APK | Not produced. |
| Record host-specific validation and artifact hashes | Not produced. |

**Phase 1 exit condition is not met yet:** both unmodified product targets must
build on suitable external hosts and have validation reports. A Windows
installer `.exe` is an additional packaging goal, not an existing artifact.

## Next actions

1. Run the Windows and Android runbook steps on external machines with adequate
   storage and the pinned toolchains.
2. Evaluate GitHub Actions only after runner-capacity checks; do not enable a
   workflow that cannot accommodate Chromium's checkout and build requirements.
3. Replace the proposed baseline status only after both product targets build
   and validation reports are complete.

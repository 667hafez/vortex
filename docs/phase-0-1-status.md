# Phase 0 and Phase 1 status

Updated: 2026-12-31 — owner scope revised to Windows PC and Android

## Current scope

- Product targets: **Windows PC x64 (`exe`)** and **Android arm64 (`apk`)**.
- Linux is not a product target. It remains only the required build host for
  Android Chromium under the current architecture.
- Session storage limit: **1024 MB**. No Chromium checkout or build will be
  performed in this workspace.
- GitHub connector/API access: unavailable in this session; no repository or
  Actions operation has been performed.

## Phase 0 — Project foundation

| Item | Status |
| --- | --- |
| Confirm project name VORTEX | Complete — owner selected VORTEX. |
| Prepare public repository name `vortex` | Selected; repository not created. |
| Add architecture and build documentation | Complete in the local scaffold, with scope override. |
| Add MPL-2.0 license and third-party notices | Complete in the local scaffold. |
| Add contribution, security, and code-of-conduct files | Complete; private reporting channels must be configured before publication. |
| Add issue templates and label plan | Complete locally. |
| Create the public GitHub repository | Blocked: GitHub connector/API access is unavailable here. |
| Establish branch protection, labels, and CI permissions on GitHub | Not applied; requires authorized repository access. |

**Phase 0 exit condition is not met yet:** the local foundation is usable, but
the public repository and development-process settings are not established.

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

## Next authorized actions

1. Use an approved secure GitHub mechanism outside this chat if repository/CI
   access is required; do not paste credentials into chat or files.
2. Run the Windows and Android runbook steps on external machines with adequate
   storage and the pinned toolchains.
3. Evaluate GitHub Actions only after access and runner-capacity checks.
4. Replace the proposed baseline status only after both product targets build
   and validation reports are complete.

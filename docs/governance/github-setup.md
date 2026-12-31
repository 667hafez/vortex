# GitHub repository and CI setup

## Completed setup

- Authenticated GitHub CLI user: `667hafez` through web/device authorization.
- Created public repository: **https://github.com/667hafez/vortex**.
- Pushed the initial VORTEX documentation scaffold to `main`.
- Applied the initial issue labels from `issue-labels.md`.
- Protected `main` with pull-request review, conversation-resolution, and
  force-push/deletion restrictions.
- Set GitHub Actions default token permission to `read` and disabled workflow
  approval of pull-request reviews.
- Enabled private vulnerability reporting.

Authentication credentials are kept outside the workspace and are not printed
or committed. Do not paste tokens into chat, source files, commits, issues, or
logs.

## Remaining owner review

- Review the private code-of-conduct reporting contact before accepting public
  contributions.
- Confirm the intended reviewers and any required status checks as workflows are
  added.
- Do not enable paid services, cloud infrastructure, broad organization
  permissions, or release signing without separate explicit authorization.

## Windows and Android build consideration

GitHub is a repository and CI platform, not an APK or EXE build SDK. Android
SDK/NDK and Windows SDK/Visual Studio toolchains remain separate requirements.

A future workflow could use a Windows runner for `chrome.exe` and a Linux runner
for the Android APK, then upload artifacts. This is only a plan, not an enabled
workflow. Before using hosted runners, verify their CPU, RAM, disk, network, and
time limits against the pinned Chromium instructions. Chromium checkouts and
builds are large; a self-hosted or owner-managed builder may be necessary.

The current session has a **1024 MB storage limit**. Do not fetch Chromium,
`depot_tools` dependencies, Android SDKs, or build outputs into this workspace.
Use external build machines or appropriately sized CI runners.

## Initial workflows to add later

- Documentation and template validation on pushes and pull requests.
- Rust formatting, unit tests, and integration tests when Phase 3 creates the
  workspace.
- Bridge ABI tests when Phase 3 creates the C ABI.
- Windows and Android compile/browser tests after external Phase 1 validation.
- Installer, extension, security, performance, packaging, and release checks at
  their respective phases.

No Chromium build workflow is enabled by this document.

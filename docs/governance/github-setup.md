# GitHub repository and CI setup

## Completed setup

- Authenticated GitHub CLI user: `667hafez` through web/device authorization.
- Created public repository: **https://github.com/667hafez/vortex**.
- Pushed the initial VORTEX documentation scaffold to `main`.
- Applied the initial issue labels from `issue-labels.md`.
- Protected `main` with pull-request review for contributors, conversation
  resolution, and force-push/deletion restrictions; repository-admin bypass
  remains allowed.
- Set GitHub Actions default token permission to `read` and disabled workflow
  approval of pull-request reviews.
- Enabled private vulnerability reporting.
- Added a manual-only Android proof-of-build workflow and helper. It is prepared
  but **not triggered** because no self-hosted runner is registered yet.

Authentication credentials are kept outside the workspace and are not printed
or committed. Do not paste tokens or runner registration tokens into chat,
source files, commits, issues, or logs.

## Remaining owner review and runner setup

- Review the private code-of-conduct reporting contact before accepting public
  contributions.
- Register an external Linux x86_64 self-hosted runner through GitHub's secure
  runner-registration flow and add the `vortex-android` label. See
  [Android self-hosted runner instructions](../build/android-self-hosted-runner.md).
- Confirm intended reviewers and required status checks as workflows are added.
- Do not enable paid services, cloud infrastructure, broad organization
  permissions, or release signing without separate explicit authorization.

## Android-first build consideration

GitHub is a repository and CI platform, not an APK or EXE build SDK. Android
SDK/NDK and Windows SDK/Visual Studio toolchains remain separate requirements.

The workflow at `.github/workflows/android-apk.yml` targets a self-hosted runner
with labels `self-hosted`, `linux`, `x64`, and `vortex-android`. It builds
unmodified Chromium's `chrome_public_apk` first and uploads the APK and metadata
as an Actions artifact. Standard GitHub-hosted runners do not have enough disk
for Chromium; do not substitute `ubuntu-latest` for the self-hosted runner.

The current session has a **1024 MB storage limit**. Do not fetch Chromium,
`depot_tools` dependencies, Android SDKs, or build outputs into this workspace.
Use the external self-hosted runner or another appropriately sized builder.

## Initial workflows to add later

- Documentation and template validation on pushes and pull requests.
- Rust formatting, unit tests, and integration tests when Phase 3 creates the
  workspace.
- Bridge ABI tests when Phase 3 creates the C ABI.
- Windows compile/browser tests after the Android proof and external validation.
- Installer, extension, security, performance, packaging, and release checks at
  their respective phases.

The Android workflow is prepared but not triggered; no APK has been produced.

# GitHub repository and CI setup checklist

The owner has selected **VORTEX** and a **public repository named `vortex`**.
This checklist has not been executed in this session.

## Current access limitation

- GitHub is not available as a connector in this session, and the GitHub CLI is
  not installed. No repository, API, or Actions operation has been performed.
- Use the owner's approved secure GitHub authorization mechanism outside this
  chat if access is required. Do not paste a personal access token into chat,
  source files, commits, issues, or logs.
- Use a fine-grained token with only the permissions needed for the task and
  revoke it when complete. Do not enable paid services, cloud infrastructure, or
  broad organization permissions without separate explicit authorization.

GitHub is a repository and CI platform, not an APK or EXE build SDK. Android
SDK/NDK and Windows SDK/Visual Studio toolchains remain separate requirements.

## Repository and initial content

1. Confirm the intended GitHub account or organization.
2. Create an empty public repository named `vortex` (avoid an automatically
   generated README/license if uploading this scaffold).
3. Upload the reviewed files, including `ARCHITECTURE.md`, `CURRENT_SCOPE.md`,
   `LICENSE`, and `THIRD_PARTY_NOTICES.md`.
4. Confirm that no credentials, signing keys, profiles, large checkouts, or
   build artifacts are included.
5. Configure `main`, `release/<milestone>`, and `feature/<name>` branches.
6. Protect `main` with pull requests and appropriate reviews. Add required status
   checks only after the corresponding workflows exist and pass.
7. Apply the initial labels from `issue-labels.md`.
8. Enable private vulnerability reporting and a private code-of-conduct reporting
   channel before publication.

## CI permissions

Add GitHub Actions only after repository creation and access are established.
Start with least privilege, for example:

```yaml
permissions:
  contents: read
```

Do not grant `packages: write`, `actions: write`, `id-token: write`, or broad
organization permissions until a specific workflow requires them. Keep signing
keys and other long-lived secrets out of source control.

## Windows and Android build consideration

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

No workflow is enabled by this checklist alone.

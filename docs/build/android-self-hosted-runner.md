# Android APK first: self-hosted runner

**Status:** workflow prepared; no self-hosted runner has been registered by the
agent and no APK has been built.

The first artifact is **unmodified Chromium** from `chrome_public_apk`, used as
the Phase 1 proof of build. A branded VORTEX APK is a subsequent Phase 2 step.

## Runner requirements

Use an external Linux x86_64 machine or VM, not this 1024 MB session workspace.
The workflow deliberately checks for:

- At least **16 GiB RAM** for a reliable proof-of-build.
- At least **100 GB free disk** on the build filesystem.
- Git, Python 3, and the ability to run Chromium's dependency installation
  script. The runner administrator must provide any required `sudo` access or
  preinstall the dependencies; the workflow does not escalate privileges itself.

Standard GitHub-hosted runners do not meet the disk requirement. Do not switch
this job to `ubuntu-latest` expecting a Chromium build to succeed.

## Register the runner

1. Open **https://github.com/667hafez/vortex/settings/actions/runners** while
   signed in with an account that can administer the repository.
2. Choose **New self-hosted runner → Linux** and follow GitHub's instructions.
3. When configuring the runner, add the custom label **`vortex-android`** in
   addition to its default labels. The workflow selects
   `self-hosted`, `linux`, `x64`, and `vortex-android`.
4. Do not paste the runner registration token into chat, issues, source files,
   or logs. Obtain it through GitHub's secure runner-registration flow.
5. Confirm that the runner appears online with the required labels.

The equivalent configuration command, when using GitHub's downloaded runner
bundle, is:

```bash
./config.sh \
  --url https://github.com/667hafez/vortex \
  --token "$REGISTRATION_TOKEN" \
  --labels vortex-android
```

Set `REGISTRATION_TOKEN` yourself through the secure registration flow; it is
not supplied in this repository or conversation.

## Start the APK build

1. Open **Actions → Android APK proof of build** in the repository.
2. Choose **Run workflow**. The workflow is manual-only to prevent accidental
   large builds on every push.
3. Wait for the self-hosted runner to pick up the job. The build can take many
   hours and requires substantial network and disk I/O.
4. Download the **vortex-chromium-android-arm64** artifact from the completed
   run. It contains the APK and a small metadata file with revisions and hashes.

The artifact is a Chromium proof-of-build, not a branded VORTEX release. Record
the result in `docs/build/validation/` before moving to VORTEX branding.

## Files

- Workflow: `.github/workflows/android-apk.yml`
- Build helper: `chromium/scripts/build-android-ci.sh`
- Baseline: `chromium/version/baseline.json`

# Phase 1: Android APK first, then Windows PC

**Build order:** Android arm64 first using a self-hosted Linux runner; Windows
x64 second. See [Android self-hosted runner instructions](android-self-hosted-runner.md).

**Status:** prepared on 2026-12-31; not executed.  
**Session constraint:** 1024 MB storage; do not fetch or build Chromium here.  
**Required build hosts:** Windows x64 for PC and a Linux x86_64 host/CI runner
for Android. Linux is not a product target.

## 1. Artifacts and pinned inputs

| Item | Value |
| --- | --- |
| Chromium tag | `159.0.8154.112` |
| Chromium commit | `320e043c27115e490236803d38a3bac84239eff5` |
| `depot_tools` commit | `4f03b64de807e57fa0c1168cb3e272237bc21511` |
| Windows proof-of-build | `chrome`, producing `out/Windows/chrome.exe` |
| Windows installer, later packaging step | `mini_installer`, producing an installer `.exe` |
| Android proof-of-build | `chrome_public_apk`, producing APK files |

These are unmodified Chromium artifacts, not branded VORTEX releases. A
`chrome.exe` program binary and an installer `.exe` are different artifacts;
do not claim an installer until the installer target has actually succeeded.

Machine-readable metadata is in
[`chromium/version/baseline.json`](../../chromium/version/baseline.json).

## 2. External host requirements

The pinned official instructions require substantial external storage and
build resources. The 1024 MB session limit cannot satisfy them.

### Windows PC

The pinned Windows instructions specify an x86-64 machine running Windows 10
or newer, an NTFS-formatted drive with at least 100 GB free space, at least 8 GB
RAM (more than 16 GB recommended), Git, Python, and Visual Studio 2026 with the
required C++/MFC/ATL components and Windows SDK. Consult the pinned instructions
for the exact SDK and debugging-tool versions before installation:

<https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/windows_build_instructions.md>

### Android

Android Chromium builds must run on Linux, not Windows or macOS. Use an x86-64
Linux machine or CI runner with at least 8 GB RAM (more than 16 GB recommended)
and at least 100 GB free disk. Git and Python are required; Chromium's hooks
provide the pinned build tools and Android SDK/NDK components. An arm64 Android
device or emulator is optional for the install smoke test.

<https://chromium.googlesource.com/chromium/src/+/320e043c27115e490236803d38a3bac84239eff5/docs/android_build_instructions.md>

## 3. Windows PC build

Use a suitable Windows x64 machine and `cmd.exe` for the initial `depot_tools`
setup, as required by the pinned Windows instructions. Review the Visual Studio
installation requirements first. The following is a preparation outline, not
evidence of a successful build:

```bat
cd C:\src
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git
set PATH=C:\src\depot_tools;%PATH%
set DEPOT_TOOLS_UPDATE=0
set DEPOT_TOOLS_WIN_TOOLCHAIN=0
set vs2026_install=C:\Program Files\Microsoft Visual Studio\2026\Community

gclient
mkdir chromium && cd chromium
fetch --nohooks chromium
cd src
git fetch origin tag 159.0.8154.112
git checkout 320e043c27115e490236803d38a3bac84239eff5
gclient sync -D --force --reset
gclient runhooks
```

Adjust `vs2026_install` to the actual Visual Studio installation. Verify the
checkout and `chrome/VERSION` before building. Then generate a Windows output
directory and set these GN arguments:

```gn
target_os = "win"
target_cpu = "x64"
is_debug = false
```

Build and smoke-test the program binary:

```bat
gn gen out\Windows
autoninja -C out\Windows chrome
out\Windows\chrome.exe --version
```

For a separate installer packaging experiment, after the program build is
validated:

```bat
autoninja -C out\Windows mini_installer
```

Record the actual installer path and hash; do not assume a filename. Installer
signing and release packaging are later release-engineering work.

## 4. Android build

Use a separate suitable Linux x86_64 build host and keep all large checkouts
outside this VORTEX session workspace:

```bash
set -euo pipefail
export VORTEX_WORK="$HOME/vortex-chromium-android"
mkdir -p "$VORTEX_WORK"
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git \
  "$VORTEX_WORK/depot_tools"
git -C "$VORTEX_WORK/depot_tools" checkout \
  4f03b64de807e57fa0c1168cb3e272237bc21511
export PATH="$VORTEX_WORK/depot_tools:$PATH"
export DEPOT_TOOLS_UPDATE=0

cd "$VORTEX_WORK"
fetch --nohooks android
cd src
git fetch origin tag 159.0.8154.112
git checkout 320e043c27115e490236803d38a3bac84239eff5
gclient sync -D --force --reset
./build/install-build-deps.sh
gclient runhooks

gn gen out/Android \
  --args='target_os="android" target_cpu="arm64" is_debug=false'
autoninja -C out/Android chrome_public_apk
find out/Android -type f -name '*.apk' -print
```

Review `build/install-build-deps.sh` before running it; it may install system
packages. Use a fresh checkout before any forced sync. No Google API keys are
required for the basic build.

## 5. Validate and record

On each external host, record:

- Host OS, CPU, RAM, free disk, and relevant toolchain versions.
- Chromium and `depot_tools` commits and `chrome/VERSION` contents.
- Exact GN arguments and build commands.
- `chrome.exe` or APK paths and SHA-256 hashes.
- Optional `mini_installer` result, if attempted.
- Launch/install smoke tests and redacted logs.

For Android, an optional device test requires an arm64 device/emulator:

```bash
adb devices
adb shell getprop ro.product.cpu.abi   # expected: arm64-v8a
out/Android/bin/chrome_public_apk install
```

Do not disable package verification or Chromium sandboxing to make a test pass.

## 6. GitHub Actions consideration

GitHub Actions could orchestrate a Windows job for the PC artifact and a Linux
job for the Android artifact, then upload artifacts. It is not a build SDK and
is not connected in this session. Before enabling such a workflow, verify that
the selected hosted or self-hosted runners can accommodate Chromium's large
checkout, dependencies, build time, and disk requirements. Do not enable a
workflow that merely fails because the runner is too small.

## Exit condition

Phase 1 is complete only when the Windows and Android unmodified targets build
successfully on external hosts and validation reports are recorded. A Windows
installer `.exe` remains a separate packaging goal.

#!/usr/bin/env bash
# Build the pinned unmodified Chromium Android target on a suitable external
# self-hosted Linux runner. This script intentionally refuses to run without
# explicit CI opt-in and a dedicated external build directory.
set -euo pipefail

if [[ "${VORTEX_ALLOW_ANDROID_BUILD:-0}" != "1" ]]; then
  echo "Refusing to start a Chromium build without VORTEX_ALLOW_ANDROID_BUILD=1." >&2
  exit 2
fi
: "${VORTEX_ANDROID_BUILD_ROOT:?Set VORTEX_ANDROID_BUILD_ROOT to an external build directory}"

if [[ "$(uname -s)" != "Linux" || "$(uname -m)" != "x86_64" ]]; then
  echo "Android CI requires an x86_64 Linux build host." >&2
  exit 1
fi
if [[ "$VORTEX_ANDROID_BUILD_ROOT" == *" "* ]]; then
  echo "The build path must not contain spaces." >&2
  exit 1
fi
for tool in git python3 free df; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Required tool is missing: $tool" >&2
    exit 1
  fi
done

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BASELINE="$ROOT/chromium/version/baseline.json"
CHROMIUM_TAG="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["chromium"]["tag"])' "$BASELINE")"
CHROMIUM_COMMIT="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["chromium"]["commit"])' "$BASELINE")"
DEPOT_TOOLS_REVISION="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["depot_tools"]["revision"])' "$BASELINE")"
BUILD_ROOT="$VORTEX_ANDROID_BUILD_ROOT"

if [[ -e "$BUILD_ROOT" && -n "$(find "$BUILD_ROOT" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
  echo "Build directory must be empty: $BUILD_ROOT" >&2
  exit 1
fi
mkdir -p "$BUILD_ROOT"

# Use reliable proof-of-build thresholds rather than attempting a known
# under-resourced build. These are intentionally stricter than the official
# absolute minimums; adjust only after validating on the actual host.
ram_bytes="$(free -b | awk '/^Mem:/ {print $2}')"
disk_bytes="$(df -P -B1 "$BUILD_ROOT" | awk 'NR==2 {print $4}')"
if (( ram_bytes < 17179869184 )); then
  echo "At least 16 GiB RAM is required for this CI proof-of-build; found $ram_bytes bytes." >&2
  exit 1
fi
if (( disk_bytes < 100000000000 )); then
  echo "At least 100 GB free disk is required; found $disk_bytes bytes." >&2
  exit 1
fi
printf 'Host preflight: %s RAM bytes, %s free disk bytes\n' "$ram_bytes" "$disk_bytes"

export DEPOT_TOOLS_UPDATE=0
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git \
  "$BUILD_ROOT/depot_tools"
git -C "$BUILD_ROOT/depot_tools" checkout "$DEPOT_TOOLS_REVISION"
export PATH="$BUILD_ROOT/depot_tools:$PATH"

cd "$BUILD_ROOT"
fetch --nohooks android
cd src
if ! git cat-file -e "${CHROMIUM_COMMIT}^{commit}" 2>/dev/null; then
  git fetch origin tag "$CHROMIUM_TAG"
fi
git checkout "$CHROMIUM_COMMIT"
gclient sync -D --force --reset

# Do not escalate privileges implicitly. The runner administrator must provide
# the sudo access required by this script or preinstall its dependencies.
./build/install-build-deps.sh
gclient runhooks

if [[ "$(git rev-parse HEAD)" != "$CHROMIUM_COMMIT" ]]; then
  echo "Dependency synchronization changed the pinned Chromium revision." >&2
  exit 1
fi
if [[ -n "$(git status --porcelain)" ]]; then
  echo "The Chromium checkout is not clean after dependency setup." >&2
  git status --short >&2
  exit 1
fi
python3 - "$PWD/chrome/VERSION" "$BASELINE" <<'PY'
import json
import sys
version_path, baseline_path = sys.argv[1:]
with open(version_path, encoding="utf-8") as handle:
    values = dict(
        line.strip().split("=", 1)
        for line in handle
        if line.strip() and not line.lstrip().startswith("#") and "=" in line
    )
with open(baseline_path, encoding="utf-8") as handle:
    expected = json.load(handle)["chromium"]["version"]
actual = {key.lower(): int(values[key]) for key in ("MAJOR", "MINOR", "BUILD", "PATCH")}
if actual != expected:
    raise SystemExit(f"chrome/VERSION mismatch: expected {expected}, found {actual}")
PY
for tool in gn autoninja sha256sum; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Required build tool is missing after hooks: $tool" >&2
    exit 1
  fi
done

gn gen out/Android --args='target_os="android" target_cpu="arm64" is_debug=false'
autoninja -C out/Android chrome_public_apk

mapfile -t apks < <(find out/Android -type f -name '*.apk' -print)
if [[ ${#apks[@]} -eq 0 ]]; then
  echo "chrome_public_apk completed but no APK was found." >&2
  exit 1
fi

{
  echo "Chromium commit: $(git rev-parse HEAD)"
  echo "depot_tools commit: $(git -C "$BUILD_ROOT/depot_tools" rev-parse HEAD)"
  echo "Host: $(uname -a)"
  echo "chrome/VERSION:"
  cat chrome/VERSION
  echo "Memory:"
  free -h
  echo "Disk:"
  df -h "$BUILD_ROOT"
  echo "APK SHA-256:"
  sha256sum "${apks[@]}"
} > "$BUILD_ROOT/android-build-metadata.txt"

printf '\nAndroid proof-of-build artifacts:\n'
printf '  %s\n' "${apks[@]}"
printf 'Metadata: %s\n' "$BUILD_ROOT/android-build-metadata.txt"
cat "$BUILD_ROOT/android-build-metadata.txt"

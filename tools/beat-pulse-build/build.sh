#!/usr/bin/env bash
# Builds src/radiant/*.java into the smali that the Manager injects for the Beat Pulse patch
# (Manager/app/src/main/assets/beat-pulse-patch/radiant). Same toolchain and overrides as karaoke-audio-build.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
# Compose types: the shared stubs plus the few that only this patch needs
stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT
cp -r "$repo/tools/kawarp-build/stubs/." "$repo/tools/rl-ext-build/stubs/." "$here/stubs/." "$stubs/"
# Kawarp's Coil stubs know more members than the shared ones
cp -r "$repo/tools/kawarp-build/stubs/coil/." "$stubs/coil/"
EXTRA_STUBS="$stubs" SRC="$here/src" OUT="${OUT:-$here/build}" DEST="${DEST:-$repo/Manager/app/src/main/assets/beat-pulse-patch/radiant}" \
    bash "$here/../karaoke-audio-build/build.sh"

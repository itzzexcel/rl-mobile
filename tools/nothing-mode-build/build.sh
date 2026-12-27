#!/usr/bin/env bash
# Builds src/radiant/*.java into the smali that the Manager injects for the Nothing patches
# (Manager/app/src/main/assets/nothing-mode-patch/radiant). Same toolchain and overrides as karaoke-audio-build.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
# TIDAL's types: the shared stubs plus the few that only these patches need
stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT
cp -r "$repo/tools/rl-ext-build/stubs/." "$here/stubs/." "$stubs/"
EXTRA_STUBS="$stubs" SRC="$here/src" OUT="${OUT:-$here/build}" \
DEST="${DEST:-$repo/Manager/app/src/main/assets/nothing-mode-patch/radiant}" bash "$here/../karaoke-audio-build/build.sh"

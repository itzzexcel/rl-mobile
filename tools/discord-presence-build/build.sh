#!/usr/bin/env bash
# Builds src/radiant/*.java into the smali that the Manager injects for the Discord Rich Presence patch
# (Manager/app/src/main/assets/discord-presence-patch/radiant). Same toolchain and overrides as karaoke-audio-build.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
# The shared stubs, plus the TIDAL members that only this patch needs
stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT
cp -r "$repo/tools/rl-ext-build/stubs/." "$repo/tools/pebble-bridge-build/stubs/." "$here/stubs/." "$stubs/"
EXTRA_STUBS="$stubs" SRC="$here/src" OUT="${OUT:-$here/build}" DEST="${DEST:-$repo/Manager/app/src/main/assets/discord-presence-patch/radiant}" \
    bash "$here/../karaoke-audio-build/build.sh"

#!/usr/bin/env bash
# Builds src/radiant/*.java into the smali that the Manager injects for the Smooth Lyrics patch
# (Manager/app/src/main/assets/smooth-lyrics-patch/radiant). Same toolchain and overrides as karaoke-audio-build.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
OUT="${OUT:-$here/build}"
DEST="${DEST:-$repo/Manager/app/src/main/assets/smooth-lyrics-patch/radiant}"
# Compose types: the shared stubs plus those that only this patch needs
stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT
cp -r "$repo/tools/kawarp-build/stubs/." "$repo/tools/rl-ext-build/stubs/." "$here/stubs/." "$stubs/"
cp -r "$repo/tools/kawarp-build/stubs/coil/." "$stubs/coil/"
EXTRA_STUBS="$stubs" SRC="$here/src" OUT="$OUT" NO_INSTALL=1 bash "$here/../karaoke-audio-build/build.sh"
# Kotlin names that are not legal in Java, beyond those the shared script restores
sedb=""; if sed --help 2>&1 | grep -q -- '--binary'; then sedb="-b"; fi
sed $sedb -i -e 's/toArgb8_81llA/toArgb-8_81llA/g' -e 's/paintLG529CI/paint-LG529CI/g' -e 's/setTransformOrigin__ExYCQ/setTransformOrigin-__ExYCQ/g' "$OUT"/smali/radiant/*.smali
if [ "${NO_INSTALL:-0}" = 1 ]; then exit 0; fi
mkdir -p "$DEST"
rm -f "$DEST"/*.smali
cp "$OUT"/smali/radiant/*.smali "$DEST/"
echo "==> installed in ${DEST#"$repo"/}"

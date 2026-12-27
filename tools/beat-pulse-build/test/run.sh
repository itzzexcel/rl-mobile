#!/usr/bin/env bash
# Runs the beat detector on a PC. With no arguments it uses synthetic music; otherwise each argument is a
# file with mono 16-bit 44.1 kHz samples.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAVA_HOME="${JAVA_HOME:-/c/Program Files/Android/Android Studio/jbr}"
out="$(mktemp -d)"
jpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }
"$JAVA_HOME/bin/javac" -nowarn -encoding UTF-8 -d "$(jpath "$out")" "$(jpath "$here/src/radiant/BeatHarness.java")" \
    "$(jpath "$here/../src/radiant/BeatFeatures.java")" "$(jpath "$here/../src/radiant/BeatTracker.java")" \
    "$(jpath "$here/../src/radiant/BeatMotion.java")" "$(jpath "$here/../src/radiant/BeatLook.java")"
"$JAVA_HOME/bin/java" -cp "$(jpath "$out")" radiant.BeatHarness "$@"

#!/usr/bin/env bash
# Checks the clock and the curves of Smooth Lyrics on a PC.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAVA_HOME="${JAVA_HOME:-/c/Program Files/Android/Android Studio/jbr}"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
jpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }
"$JAVA_HOME/bin/javac" -nowarn -encoding UTF-8 -d "$(jpath "$out")" "$(jpath "$here/src/radiant/SmoothHarness.java")" \
    "$(jpath "$here/../src/radiant/SmoothClock.java")" "$(jpath "$here/../src/radiant/SmoothMath.java")"
"$JAVA_HOME/bin/java" -cp "$(jpath "$out")" radiant.SmoothHarness

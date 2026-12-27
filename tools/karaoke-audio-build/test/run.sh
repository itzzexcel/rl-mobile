#!/usr/bin/env bash
# Compiles KaraokeAudioProcessor against JVM stand-ins (android.util.Log, functional Media3
# BaseAudioProcessor, fake radiant.KaraokeBridge) and runs the harness. No android.jar needed.
#
#   ./run.sh            # OUT defaults to a temp dir
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$(cd "$here/../src" && pwd)"

is_windows=0
case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) is_windows=1 ;; esac
if [ "$is_windows" = 1 ]; then
    JAVA_HOME="${JAVA_HOME:-/c/Program Files/Android/Android Studio/jbr}"; exe=".exe"
    command -v cygpath >/dev/null 2>&1 && JAVA_HOME="$(cygpath -u "$JAVA_HOME")"
else
    JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/default-java}"; exe=""
fi
jpath() {
    if [ "$is_windows" = 1 ] && command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi
}
OUT="${OUT:-$(mktemp -d)}"
rm -rf "$OUT/classes"
mkdir -p "$OUT/classes"

{
    find "$here/stubs" "$here/fake" "$here/src" -name '*.java'
    echo "$src/radiant/KaraokeAudioProcessor.java"
    echo "$src/radiant/KaraokeResampler.java"
} | while read -r f; do jpath "$f"; echo; done > "$OUT/sources.list"

"$JAVA_HOME/bin/javac$exe" -nowarn -encoding UTF-8 --release 8 -d "$(jpath "$OUT/classes")" \
    @"$(jpath "$OUT/sources.list")" 2>&1 | grep -v 'bootstrap class path\|source value 8\|target value 8\|^Note:\|warning: \[options\]\|^[0-9]* warning' || true
"$JAVA_HOME/bin/java$exe" -cp "$(jpath "$OUT/classes")" radiant.KaraokeHarness

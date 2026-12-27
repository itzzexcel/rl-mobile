#!/usr/bin/env bash
# Compiles the Java-authored karaoke extension classes (src/radiant/*.java) down to the smali that the
# Manager injects into TIDAL (Manager/app/src/main/assets/karaoke-patch/radiant/*.smali).
# Everything under stubs/ exists only to satisfy javac - those classes already live in the TIDAL dex,
# so they are on the classpath but never compiled into the output.
#
#   ./build.sh                       # build and install into the Manager assets
#   OUT=/tmp/kb NO_INSTALL=1 ./build.sh   # build into another dir only, do not touch the assets
#
# Overrides: JAVA_HOME, ANDROID_SDK, ANDROID_JAR, D8, BAKSMALI_CP (classpath for baksmali; built
# from the Gradle cache by default), GRADLE_CACHE, EXTRA_STUBS, SRC, JAVA_RELEASE, D8_FLAGS, OUT, DEST,
# NO_INSTALL.
# Works on Linux/macOS and on Windows under Git Bash (paths handed to the JDK are converted).
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"

is_windows=0
case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) is_windows=1 ;; esac

if [ "$is_windows" = 1 ]; then
    JAVA_HOME="${JAVA_HOME:-/c/Program Files/Android/Android Studio/jbr}"
    ANDROID_SDK="${ANDROID_SDK:-${LOCALAPPDATA:-$HOME/AppData/Local}/Android/Sdk}"
    exe=".exe"; d8name="d8.bat"; sep=";"
else
    JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/default-java}"
    ANDROID_SDK="${ANDROID_SDK:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
    exe=""; d8name="d8"; sep=":"
fi
# Normalise Windows-style values (C:\...) to POSIX form for the shell.
if [ "$is_windows" = 1 ] && command -v cygpath >/dev/null 2>&1; then
    JAVA_HOME="$(cygpath -u "$JAVA_HOME")"
    ANDROID_SDK="$(cygpath -u "$ANDROID_SDK")"
fi
ANDROID_JAR="${ANDROID_JAR:-$ANDROID_SDK/platforms/android-36/android.jar}"
D8="${D8:-$(ls -d "$ANDROID_SDK"/build-tools/*/"$d8name" 2>/dev/null | sort -V | tail -1)}"
GRADLE_CACHE="${GRADLE_CACHE:-$HOME/.gradle/caches/modules-2/files-2.1}"
# The karaoke stubs reference Compose/TIDAL types that the rl-ext stub tree already declares; files in
# our own stubs/ win over a same-path file in that tree.
EXTRA_STUBS="${EXTRA_STUBS:-$repo/tools/rl-ext-build/stubs}"
SRC="${SRC:-$here/src}"
# Matches the shipped smali: javac 11+ emits nestmate access and d8 (desugaring left on) rewrites it to
# -$$Nest$ accessors; -g:source,lines keeps the .source/.line directives.
JAVA_RELEASE="${JAVA_RELEASE:-17}"
D8_FLAGS="${D8_FLAGS:-}"
OUT="${OUT:-$here/build}"
DEST="${DEST:-$repo/Manager/app/src/main/assets/karaoke-patch/radiant}"
NO_INSTALL="${NO_INSTALL:-0}"

# d8(.bat) locates java through JAVA_HOME / PATH.
export JAVA_HOME
export PATH="$JAVA_HOME/bin:$PATH"
if [ "$is_windows" = 1 ] && command -v cygpath >/dev/null 2>&1; then export JAVA_HOME="$(cygpath -w "$JAVA_HOME")"; fi
JAVA_BIN="$(cygpath -u "$JAVA_HOME" 2>/dev/null || printf '%s' "$JAVA_HOME")/bin"
javac="$JAVA_BIN/javac$exe"
java="$JAVA_BIN/java$exe"

# Path as the JDK / d8 on this OS expects it (C:/... on Windows).
jpath() {
    if [ "$is_windows" = 1 ] && command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi
}

die() { echo "!! $*" >&2; exit 1; }
[ -x "$javac" ] || die "javac not found at $javac (set JAVA_HOME)"
[ -f "$ANDROID_JAR" ] || die "android.jar not found at $ANDROID_JAR (set ANDROID_SDK or ANDROID_JAR)"
[ -n "$D8" ] && [ -f "$D8" ] || die "d8 not found under $ANDROID_SDK/build-tools (set D8)"

newest_jar() {  # newest non-sources jar under a Gradle cache module dir
    find "$GRADLE_CACHE/$1" -name '*.jar' ! -name '*-sources.jar' ! -name '*-javadoc.jar' 2>/dev/null | sort -V | tail -1
}
if [ -z "${BAKSMALI_CP:-}" ]; then
    parts=()
    for m in com.android.tools.smali/smali-baksmali com.android.tools.smali/smali-dexlib2 \
             com.android.tools.smali/smali-util com.beust/jcommander com.google.guava/guava; do
        j="$(newest_jar "$m")"
        [ -n "$j" ] || die "baksmali dependency $m not found in $GRADLE_CACHE (set BAKSMALI_CP)"
        parts+=("$(jpath "$j")")
    done
    BAKSMALI_CP="$(IFS="$sep"; echo "${parts[*]}")"
fi

filter_javac() { grep -v 'bootstrap class path\|source value 8\|target value 8\|deprecat\|^Note:\|warning: \[options\]\|^1 warning\|^[0-9]* warnings' || true; }

rm -rf "$OUT"
mkdir -p "$OUT/stubs" "$OUT/classes" "$OUT/dex" "$OUT/smali"

echo "==> javac stubs"
{
    find "$here/stubs" -name '*.java'
    if [ -d "$EXTRA_STUBS" ]; then
        (cd "$EXTRA_STUBS" && find . -name '*.java') | while read -r rel; do
            [ -f "$here/stubs/$rel" ] || echo "$EXTRA_STUBS/${rel#./}"
        done
    fi
} | while read -r f; do jpath "$f"; echo; done > "$OUT/stubs.list"
"$javac" -nowarn -g:none --release 8 -cp "$(jpath "$ANDROID_JAR")" -d "$(jpath "$OUT/stubs")" \
    @"$(jpath "$OUT/stubs.list")" 2>&1 | filter_javac

echo "==> javac sources"
find "$SRC" -name '*.java' | while read -r f; do jpath "$f"; echo; done > "$OUT/src.list"
"$javac" -nowarn -g:source,lines --release "$JAVA_RELEASE" \
    -cp "$(jpath "$ANDROID_JAR")$sep$(jpath "$OUT/stubs")" -d "$(jpath "$OUT/classes")" \
    @"$(jpath "$OUT/src.list")" 2>&1 | filter_javac
[ -n "$(find "$OUT/classes" -name '*.class' | head -1)" ] || die "javac produced no classes"

echo "==> d8"
find "$OUT/classes" -name '*.class' | while read -r f; do jpath "$f"; echo; done > "$OUT/class.list"
"$D8" --min-api 24 $D8_FLAGS --lib "$(jpath "$ANDROID_JAR")" --classpath "$(jpath "$OUT/stubs")" \
      --output "$(jpath "$OUT/dex")" @"$(jpath "$OUT/class.list")"
[ -f "$OUT/dex/classes.dex" ] || die "d8 produced no classes.dex"

echo "==> baksmali"
"$java" -cp "$BAKSMALI_CP" com.android.tools.smali.baksmali.Main d \
    "$(jpath "$OUT/dex/classes.dex")" -o "$(jpath "$OUT/smali")"
[ -n "$(ls "$OUT"/smali/radiant/*.smali 2>/dev/null)" ] || die "baksmali produced no radiant/*.smali"

echo "==> post-process"
# Kotlin mangles value-class accessors with characters that are illegal in Java identifiers, so
# the stubs declare legal names and we restore the real ones here.
# Only touch files that need it, and keep their line endings (-b: no CRLF stripping on Windows sed).
sedb=""; if sed --help 2>&1 | grep -q -- '--binary'; then sedb="-b"; fi
# No file may need it, and that is not an error.
{ grep -rlZ 'NHjbRc\|getWidthImpl\|getHeightImpl\|drawxKDEd0' "$OUT/smali" --include='*.smali' || true; } | xargs -0 -r sed $sedb -i \
    -e 's/getSizeNHjbRc/getSize-NH-jbRc/g' \
    -e 's/getIntrinsicSizeNHjbRc/getIntrinsicSize-NH-jbRc/g' \
    -e 's/getWidthImpl/getWidth-impl/g' \
    -e 's/getHeightImpl/getHeight-impl/g' \
    -e 's/drawxKDEd0/draw-x_KDEd0/g'

if [ "$NO_INSTALL" = 1 ]; then
    echo "==> built into $OUT/smali/radiant (NO_INSTALL=1, assets untouched)"
    exit 0
fi

echo "==> install"
mkdir -p "$DEST"
# Clear previous outputs first so a refactor that drops a class can't leave a stale file behind.
rm -f "$DEST"/*.smali
for f in "$OUT"/smali/radiant/*.smali; do
    cp "$f" "$DEST/"
    echo "    -> ${DEST#"$repo"/}/$(basename "$f")"
done

#!/usr/bin/env python3
"""Checks that the patches bundled in the Manager still fit a given (unpatched) TIDAL APK.

    python scripts/check_tidal_compat.py path/to/tidal.apk

Covers Manager/app/src/main/assets/karaoke-patch, beat-pulse-patch, smooth-lyrics-patch, discord-presence-patch, nothing-mode-patch
and avrcp-seek-patch only:
  1. every hunk still finds its context, using the same exact-line search as SmaliPatchStep.kt;
  2. every class, method and field that the injected smali uses still exists in the APK. Obfuscated
     names (w10/u1, yl0/a...) change between TIDAL versions, and a missing one patches cleanly but
     crashes at runtime.

It cannot tell whether a surviving name still means the same thing, whether a register still holds the
same value, or whether the patches in patches/ conflict with these. Always test on a phone as well.

Exit code: 0 compatible, 1 broken, 2 could not run. Problems in the Beat Pulse and AVRCP patches are only
warnings, because the Manager skips those when they do not fit.

Needs Java and the smali jars from the Gradle cache (build the Manager once). Overrides: JAVA_HOME,
GRADLE_CACHE, BAKSMALI_CP.
"""
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

ASSETS = Path(__file__).resolve().parent.parent / "Manager/app/src/main/assets"
PATCH_DIRS = [("karaoke-patch", False), ("beat-pulse-patch", True), ("smooth-lyrics-patch", True), ("discord-presence-patch", True), ("nothing-mode-patch", True), ("avrcp-seek-patch", True)]  # (directory, optional)
# Patches of upstream's that one of ours goes on top of
UPSTREAM = Path(__file__).resolve().parent.parent / "patches"
ON_TOP_OF = {"smooth-lyrics-patch": ["lyrics-rl-api-render.patch"]}
# Provided by Android itself. android/support/ and androidx/ ship inside the APK, so they are checked.
FRAMEWORK = re.compile(r"L(java|javax|dalvik|android(?!/support/)|org/json|org/xml|org/w3c)/")
MEMBER = re.compile(r"(\[*L[^;\s]+;)->([^\s(:]+)(\([^)\s]*\)[^\s,}]+|:[^\s,}]+)")
TYPE = re.compile(r"L[\w$/\-]+;")
CLASS_STRING = re.compile(r'"((?:com\.(?:aspiro|tidal)|androidx)\.[\w.$]+)"')


class Dex:
    def __init__(self, name, data):
        self.name, self.d = name, data
        head = struct.unpack_from("<14I", data, 0x38)
        (_, self.string_off, _, self.type_off, _, self.proto_off, _, self.field_off,
         _, self.method_off, class_count, class_off) = head[:12]
        self.classes = {}
        for i in range(class_count):
            off = class_off + i * 32
            self.classes[self.type(self.u32(off))] = off

    def u16(self, off):
        return struct.unpack_from("<H", self.d, off)[0]

    def u32(self, off):
        return struct.unpack_from("<I", self.d, off)[0]

    def uleb(self, off):
        value = shift = 0
        while True:
            byte = self.d[off]
            off += 1
            value |= (byte & 0x7F) << shift
            if byte < 0x80:
                return value, off
            shift += 7

    def string(self, index):
        _, start = self.uleb(self.u32(self.string_off + index * 4))
        return self.d[start:self.d.index(0, start)].decode("utf-8", "replace")

    def type(self, index):
        return self.string(self.u32(self.type_off + index * 4))

    def type_list(self, off):
        return [self.type(self.u16(off + 4 + i * 2)) for i in range(self.u32(off))] if off else []

    def describe(self, cls):
        """Parent types and declared members ("name(args)ret" or "name:type") of one class."""
        off = self.classes[cls]
        parents = self.type_list(self.u32(off + 12))
        if self.u32(off + 8) != 0xFFFFFFFF:
            parents.append(self.type(self.u32(off + 8)))
        members = set()
        pos = self.u32(off + 24)
        if pos:
            counts = []
            for _ in range(4):
                count, pos = self.uleb(pos)
                counts.append(count)
            for kind, count in enumerate(counts):
                index = 0
                for _ in range(count):
                    step, pos = self.uleb(pos)
                    index += step
                    for _ in range(1 if kind < 2 else 2):  # flags, plus the code offset for methods
                        _, pos = self.uleb(pos)
                    members.add(self.field(index) if kind < 2 else self.method(index))
        return parents, members

    def field(self, index):
        off = self.field_off + index * 8
        return f"{self.string(self.u32(off + 4))}:{self.type(self.u16(off + 2))}"

    def method(self, index):
        off = self.method_off + index * 8
        proto = self.proto_off + self.u16(off + 2) * 12
        args = "".join(self.type_list(self.u32(proto + 8)))
        return f"{self.string(self.u32(off + 4))}({args}){self.type(self.u32(proto + 4))}"


class App:
    def __init__(self, apk):
        self.dexes, self.cache = [], {}
        with zipfile.ZipFile(apk) as z:
            names = [n for n in z.namelist() if re.fullmatch(r"classes\d*\.dex", n)]
            # Same order as Android: the first dex that defines a class wins
            for name in sorted(names, key=lambda n: int(re.sub(r"\D", "", n) or 1)):
                self.dexes.append(Dex(name, z.read(name)))
        if not self.dexes:
            raise SystemExit("error: no classes.dex inside (for split APKs, pass base.apk)")

    def dex_of(self, cls):
        return next((d for d in self.dexes if cls in d.classes), None)

    def has_member(self, cls, member):
        """True/False, or None when the search leaves the APK through an Android framework parent."""
        queue, seen, framework = [cls], set(), False
        while queue:
            current = queue.pop()
            if current in seen:
                continue
            seen.add(current)
            dex = self.dex_of(current)
            if dex is None:
                framework = framework or (current != "Ljava/lang/Object;" and bool(FRAMEWORK.match(current)))
                continue
            if current not in self.cache:
                self.cache[current] = dex.describe(current)
            parents, members = self.cache[current]
            if member in members:
                return True
            queue += parents
        return None if framework else False


def baksmali_command():
    home = os.environ.get("JAVA_HOME")
    if not home and os.name == "nt":
        home = r"C:\Program Files\Android\Android Studio\jbr"
    exe = "java.exe" if os.name == "nt" else "java"
    java = Path(home) / "bin" / exe if home else None
    java = str(java) if java and java.exists() else shutil.which("java")
    if not java:
        raise SystemExit("error: Java not found, set JAVA_HOME")
    cp = os.environ.get("BAKSMALI_CP")
    if not cp:
        cache = Path(os.environ.get("GRADLE_CACHE") or Path.home() / ".gradle/caches/modules-2/files-2.1")
        jars = []
        for module in ("com.android.tools.smali/smali-baksmali", "com.android.tools.smali/smali-dexlib2",
                       "com.android.tools.smali/smali-util", "com.beust/jcommander", "com.google.guava/guava"):
            found = [j for j in (cache / module).rglob("*.jar") if not j.stem.endswith(("-sources", "-javadoc"))]
            if not found:
                raise SystemExit(f"error: {module} not in the Gradle cache, build the Manager once or set BAKSMALI_CP")
            jars.append(str(max(found, key=lambda j: [int(n) for n in re.findall(r"\d+", j.stem)])))
        cp = os.pathsep.join(jars)
    return [java, "-cp", cp, "com.android.tools.smali.baksmali.Main"]


def disassemble(app, targets, out):
    """Same output as SmaliPatchStep.kt: .locals directives and sequential labels."""
    command = baksmali_command()
    by_dex = {}
    for cls in targets:
        dex = app.dex_of(cls)
        if dex:
            by_dex.setdefault(dex.name, (dex, []))[1].append(cls)
    for name, (dex, classes) in by_dex.items():
        path = out / name
        path.write_bytes(dex.d)
        run = subprocess.run(
            command + ["d", str(path), "-o", str(out / "smali"), "--use-locals", "--sequential-labels",
                       "--classes", ",".join(classes)],
            capture_output=True, text=True)
        if run.returncode or any(not (out / "smali" / f"{c[1:-1]}.smali").exists() for c in classes):
            raise SystemExit(f"error: baksmali failed on {name}\n{run.stdout}{run.stderr}")


def parse_patch(text):
    """Returns [(target class, [(line, old lines, new lines)])]."""
    files, hunk = [], None
    for line in text.replace("\r\n", "\n").rstrip("\n").split("\n"):
        header = re.match(r"@@ -(\d+)", line)
        if line.startswith("--- a/"):
            files.append((f"L{line[6:].strip().removesuffix('.smali')};", []))
            hunk = None
        elif line.startswith("+++ b/"):
            hunk = None
        elif header:
            hunk = (int(header.group(1)), [], [])
            files[-1][1].append(hunk)
        elif hunk is not None and not line.startswith("\\"):
            sign, body = line[:1] or " ", line[1:]
            if sign in " -":
                hunk[1].append(body)
            if sign in " +":
                hunk[2].append(body)
    return files


def apply_hunks(lines, hunks):
    """Applies in place, bottom up like the Manager. Returns (errors, notes)."""
    errors, notes = [], []
    for at, old, new in sorted(hunks, key=lambda h: -h[0]):
        hits = [i for i in range(len(lines) - len(old) + 1) if lines[i:i + len(old)] == old]
        if not hits:
            errors.append(f"hunk at line {at}: context not found")
            continue
        best = min(hits, key=lambda i: (abs(i - (at - 1)), -i))
        if len(hits) > 1:
            notes.append(f"hunk at line {at}: context matches {len(hits)} places, using line {best + 1}")
        elif best != at - 1:
            notes.append(f"hunk at line {at}: moved to line {best + 1}")
        lines[best:best + len(old)] = new
    return errors, notes


def missing_references(app, sources, own):
    """sources: [(label, smali text)]. Returns {missing name: labels} and the number checked."""
    missing, checked = {}, set()

    def require(label, name, ok):
        checked.add(name)
        if not ok:
            missing.setdefault(name, set()).add(label)

    for label, text in sources:
        text = "\n".join(l for l in text.splitlines() if not l.lstrip().startswith(("#", ".source")))
        for name in CLASS_STRING.findall(text):
            require(label, f'"{name}"', app.dex_of(f"L{name.replace('.', '/')};"))
        code = re.sub(r'"(?:\\.|[^"\\])*"', '""', text)
        for cls in set(TYPE.findall(code)):
            if cls not in own and not FRAMEWORK.match(cls):
                require(label, cls, app.dex_of(cls))
        for owner, name, rest in set(MEMBER.findall(code)):
            if owner.startswith("[") or owner in own or FRAMEWORK.match(owner) or not app.dex_of(owner):
                continue  # arrays, our classes, Android, or already reported as a missing class
            require(label, f"{owner}->{name}{rest}", app.has_member(owner, name + rest) is not False)
    return missing, len(checked)


def main():
    if len(sys.argv) != 2 or sys.argv[1] in ("-h", "--help"):
        print(__doc__)
        return 0 if len(sys.argv) == 2 else 2
    app = App(sys.argv[1])
    if app.dex_of("Lradiant/KaraokeBridge;"):
        raise SystemExit("error: this APK is already patched, pass the original TIDAL APK")

    broken = False
    with tempfile.TemporaryDirectory() as tmp:
        for directory, optional in PATCH_DIRS:
            folder = ASSETS / directory
            patches = [(p.name, parse_patch(p.read_text("utf-8"))) for p in sorted(folder.glob("*.patch"))]
            smali = [(p.name, p.read_text("utf-8")) for p in sorted((folder / "radiant").glob("*.smali"))]
            if not patches:
                raise SystemExit(f"error: no patches in {folder}")
            out = Path(tmp) / directory
            out.mkdir()
            disassemble(app, {cls for _, files in patches for cls, _ in files}, out)

            problems, notes, contents = [], [], {}
            for name in ON_TOP_OF.get(directory, []):
                for cls, hunks in parse_patch((UPSTREAM / name).read_text("utf-8")):
                    path = out / "smali" / f"{cls[1:-1]}.smali"
                    if path.exists():
                        lines = contents.setdefault(cls, path.read_text("utf-8").splitlines())
                        problems += [f"{name}: {cls} {e}" for e in apply_hunks(lines, hunks)[0]]
            for name, files in patches:
                for cls, hunks in files:
                    path = out / "smali" / f"{cls[1:-1]}.smali"
                    if not path.exists():
                        problems.append(f"{name}: class {cls} is gone")
                        continue
                    lines = contents.setdefault(cls, path.read_text("utf-8").splitlines())
                    errors, moved = apply_hunks(lines, hunks)
                    problems += [f"{name}: {cls} {e}" for e in errors]
                    notes += [f"{name}: {n}" for n in moved]

            added = [(name, "\n".join(l for _, hunks in files for _, _, new in hunks for l in new))
                     for name, files in patches]
            own = {f"Lradiant/{name.removesuffix('.smali')};" for name, _ in smali}
            upstream = {}
            if directory in ON_TOP_OF:
                upstream = {f"Lradiant/{p.stem};": p.read_text("utf-8") for p in (UPSTREAM / "extension/radiant").glob("*.smali")}
                for owner, name, rest in sorted(set(MEMBER.findall("\n".join(t for _, t in smali)))):
                    if owner in upstream and owner not in own and not re.search(
                            r"^\.(?:method|field) .*(?<![\w$])" + re.escape(name + rest) + r"(?![\w;])", upstream[owner], re.M):
                        problems.append(f"missing {owner}->{name}{rest} in upstream's patches")
            missing, checked = missing_references(app, smali + added, own | upstream.keys())
            problems += [f"missing {n}  (used by {', '.join(sorted(u))})" for n, u in sorted(missing.items())]

            status = "OK" if not problems else "WARNING (optional, will be skipped)" if optional else "BROKEN"
            print(f"{directory}: {status} - {len(patches)} patch file(s), {checked} references checked")
            for line in problems:
                print(f"  x {line}")
            for line in notes:
                print(f"  - {line}")
            broken = broken or bool(problems and not optional)
    print("\nBROKEN: do not release for this TIDAL version" if broken else "\nCompatible. Still test on a phone.")
    return 1 if broken else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit as stop:
        if isinstance(stop.code, str):
            print(stop.code, file=sys.stderr)
            sys.exit(2)
        raise

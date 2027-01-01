# Notes for agents

This is itzzexcel's fork of `meowarex/rl-mobile`. The Manager (`Manager/`) patches TIDAL for Android at
the smali level. Upstream decides which TIDAL version is targeted (`tidalVersionCode` in `patches/data.json`).

The fork is shown to people as Afterglow, and its app as Afterglow Manager. The repo, the package name, the release tags
and `rl-karaoke-manager.apk` keep their names, because installed Managers update through them. Radiant Lyrics keeps its
own name wherever it is upstream's work.

## What belongs to this fork

Only change these unless the user asks for more:

- `Manager/app/src/main/assets/karaoke-patch/` and `Manager/app/src/main/assets/avrcp-seek-patch/`
- `Manager/app/src/main/assets/beat-pulse-patch/` and `Manager/app/src/main/assets/nothing-mode-patch/`, with their
  sources in `tools/beat-pulse-build/` and `tools/nothing-mode-build/`, and `Manager/.../rlmobile/nothing/`
- `Manager/app/src/main/assets/smooth-lyrics-patch/`, with its source in `tools/smooth-lyrics-build/`
- `Manager/app/src/main/assets/discord-presence-patch/`, with its source in `tools/discord-presence-build/`
- `Manager/app/src/main/kotlin/com/meowarex/rlmobile/karaoke/`
- `KaraokePatchControls.kt` and `BluetoothSeekPatchControls.kt` in `ui/screens/patchopts/components/`
- `tools/karaoke-audio-build/`, `scripts/quantize_kara2_qnn.py`, `scripts/check_tidal_compat.py`
- `network/services/ForkReleasesService.kt`, `res/values/fork.xml` and the fork identity in `build.gradle.kts`

Everything in `patches/`, and Kawarp, is upstream's. `PatchSpec.kt`, `SmaliPatchStep.kt`,
`PatchSelectionAccordion.kt`, `AndroidManifest.xml` and `build.gradle.kts` are shared: keep edits there
small so upstream merges stay easy. `git log --author=itzzexcel` shows who wrote what.

## When the TIDAL version changes

Run this on the original, unpatched APK of the new version, and before every release:

    python scripts/check_tidal_compat.py path/to/tidal.apk

If it reports a problem:

1. Disassemble the new APK and find each class by what it contains, never by its old name. TIDAL's short
   names (`n0`, `w10/u1`, `yl0/a`) are obfuscated and change between versions. A class with the old name may
   exist and be something else: the code the AVRCP patch needs is in `player/n0` in 2.213.0 but was in
   `player/m0` in 2.200.0.
2. Useful landmarks:
   - AVRCP patch: the class that calls `PlaybackStateCompat$Builder;->setActions`. Its two methods return
     `0x40` (fast forward) and `0x8` (rewind) after calling `canSeekBackOrForward()`.
   - Karaoke audio: `DefaultAudioSink$DefaultAudioProcessorChain`, a Media3 name that is not obfuscated.
   - Player button: `PlayerScreenKt`. The register passed to `KaraokeButton.a` must hold the `Composer` at
     that point. The checker cannot verify this.
3. The karaoke smali in `karaoke-patch/radiant/` is generated. Edit the Java in
   `tools/karaoke-audio-build/src` and the TIDAL signatures in its `stubs/`, then run `build.sh`. Never edit
   the generated smali by hand.
4. Run the checker again, then patch and open TIDAL on a phone. A passing check does not prove that it runs.

A bundled karaoke patch that does not fit stops the whole patching run, upstream's patches included. The
AVRCP patch is optional: it is skipped with a line in the log.

## Things that are easy to get wrong

- Holding the paddle on Nothing Headphone (1) does not send AVRCP keys. The Nothing X app calls `seekTo` on
  TIDAL's media session, and needs notification access to do so. The AVRCP patch is not involved.
- Snapdragon uses QNN with the A16W8 per-channel models; Exynos and Tensor use NNAPI with the FP32 models. MediaTek is
  not supported.
- Judge quantized models on a phone's NPU, never on a CPU. On the SM8735, A16W16 has about 19 dB of signal to
  error and A16W8 per-channel about 32 dB, while a CPU ranks them the other way round. That chip has no FP16.
  `scripts/quantize_kara2_qnn.py --music <folder>` builds the shipped models.
- To test the sound without playing anything, use a debug build and `KaraokeDebugReceiver` with `--es stems file`:
  it reads `in.pcm` and writes the separated stems to files.
- The models only work at 44.1 kHz. `KaraokeResampler` converts other rates inside TIDAL's process.
- The models return peaks above full scale. `PeakLimiter` lowers them instead of clipping.
- One APK carries two ONNX Runtime builds, QNN (default) and NNAPI. `karaoke/OrtRuntime.kt` picks one before any
  `ai.onnxruntime` class is used. Both must be the same version, and the NNAPI library names must sort before
  `libonnxruntime4j_jni.so`.
- The Manager is `com.itzzexcel.rlmobile` (`.debug` for debug builds). The code namespace is still
  `com.meowarex.rlmobile`, so that upstream merges stay easy. The patched TIDAL has its own package name.
- A new Manager package name must be added to both `KaraokeBridge.java` and `ManifestPatcher.kt`.
- `fork-release.yml` builds tags like `v2.4.0-karaoke.7` and leaves a draft that still has to be signed. Its Actions
  secrets must never reach a file, a log or the repo.
- Building rewrites `assets/patches-manifest.json`. If only its line endings changed, restore it.

- Beat Pulse wraps the modifier of whichever player background is installed. It never touches Kawarp or upstream's
  patches, and must stay that way. `BeatCover` loads the cover, `BeatLook` picks light, blur and colour for it, and
  `BeatScene` draws the background. `BeatLiquid` is only for when there is no cover.
  The sound comes from what is written to the `AudioTrack`; `BeatTap` works out which moment is being heard. Bass,
  voice and hits lead the movement and the beat grid only adds weight. Light must never flash quickly, and greys must
  stay neutral. `BeatLook.gain` makes the light of the background follow that of the cover along a straight line. It
  repeats the maths of `GRADE` in `BeatScene`: change both together.
  `deep` and `lean` only act on muted covers, and must stay neutral on vivid ones.
  Test with `tools/beat-pulse-build/test/run.sh`, optionally with mono 16 bit 44.1 kHz files.
- Smooth Lyrics goes on top of `lyrics-rl-api-render.patch` and never edits it: it swaps the call to `RLLyrics.render`,
  wraps the line's modifier and replaces the list's scroll. `SmoothLyrics` reads the words and times from `WordLyrics`
  and draws them with `SmoothLine`; the text is laid out once and nothing recomposes while it plays. Translations,
  breaks, right-to-left text and the Line and Word styles still go to upstream's renderer.
  - Move a line with its layer and not with the canvas, because clipped text outside of its layer is not drawn.
  - The list moves on a little before the next line is sung. It gets there one frame after it is asked to, so subtract
    `behind()` until then or every line change flashes.
  - `zoom` turns TIDAL's own enlargement off for the lines drawn here. With both, the scale also multiplies the
    movement and the line jumps.
  - Lines of the singer on the right need the full width, or a single row stays on the left.
  - `loading` keeps lyrics that Radiant already has when TIDAL starts the same track in another player. They would
    otherwise load forever.
  - Unsung words imitate white added to the background, using the colour in `BeatScene.shade` if Beat Pulse is there.
  - A class whose lines upstream has changed is skipped. `check_tidal_compat.py` applies upstream's patch first and also
    checks the fields it reads. Test the clock and curves with `tools/smooth-lyrics-build/test/run.sh`, and line changes
    with a screen recording, frame by frame: also after a seek, in a duet, and when returning to an earlier track.
- Nothing Mode and Uncapped 120 Hz are only listed when `Build.MANUFACTURER` is `Nothing`, and their code checks it
  again. The typefaces are read from `/system/fonts` and must never be copied into the repo or the APK.
  Styles are marked with a font number that belongs to no resource, and the hook in `h20/a` answers for it.
- `__RL_BEAT_DOTS__` in `beat-pulse.patch` is filled in by `SmaliPatchStep`: 0 liquid, 1 white dots, 3 coloured
  dots, 4 liquid with dots as an accent.
- Discord Rich Presence binds from TIDAL's process to the service of the Discord app
  (`com.discord.socialsdk.rpc.IDiscordRpcService`). Discord's own SDK is proprietary and must not be added, and an
  account token must never be used. `DiscordRpc` writes the AIDL calls by hand: the transaction codes are their order in
  the interface. The patch is off by default, and the playlist button only appears for public playlists.
  `DiscordSwitch` adds a switch to the rows that `km/a` lists for TIDAL's audio settings.
  `paused-icon` is an asset of the application whose id is in `DiscordPresence.java`. Logs use the tag `RLDiscord`.

## Updates and releases

- Release builds carry their patches inside, see `BundledPatches`. Other builds take them from upstream's release site,
  but only releases for `verifiedTidalVersion` in `build.gradle.kts` (`getCompatibleRelease`). Only change that number
  after the checker passes.
- Manager updates come from this fork's GitHub releases. To make one: raise `forkBuild` in `build.gradle.kts` and push
  the tag `v<versionName>-karaoke.<forkBuild>`. Sign the APK of the draft, attach it as `rl-karaoke-manager.apk`,
  remove the unsigned one, title it `Afterglow <forkBuild>` and publish. Do not publish unless the user asks.
- The quantized models are downloaded from the release tag in `ModelCatalog.kt` (`karaoke-models-a16w8pc`). Upload
  new models before the Manager that needs them, under a new tag and file name so that older Managers keep working.
- The signing key is never in the repo. Without it, Gradle silently signs release builds with the debug key, and
  Android rejects them as updates. Before publishing, check the certificate with `apksigner verify --print-certs`.

## Bringing in upstream updates

Upstream's Manager APK cannot update this one (different package and key), so its changes arrive as code:

1. `python scripts/merge_upstream.py` lists what is new and any conflicts. It changes nothing.
2. `python scripts/merge_upstream.py --merge` merges without committing. In conflicts, keep upstream's change and
   reapply this fork's part on top.
3. If the TIDAL version changed, follow the TIDAL update steps above, then set `verifiedTidalVersion`.
4. Check that `UpdaterViewModel` and `UpdateCheckWorker` still use `ForkReleasesService`, and that nothing new
   calls `latestWith(PATCHES_ZIP)` or `latestWith(DATA_JSON)` directly.
5. Build, run the tests and try it on a phone. `versionName` follows upstream; raise only `forkBuild`.

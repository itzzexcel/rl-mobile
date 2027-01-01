# Afterglow

**A fork of rl-mobile, based on [Radiant Lyrics](https://radiant-lyrics.org) by meowarex.**

> This is a modified version by itzzexcel of the [original repository](https://github.com/meowarex/rl-mobile). It is not
> an official build, so please do not report its problems to meowarex.
>
> **[Download](https://github.com/itzzexcel/rl-mobile/releases/latest)** ·
> **[What Afterglow adds](#what-afterglow-adds)** · **[Installation](#installation)**

A Manager app for Android that patches TIDAL to bring the Radiant Lyrics experience to mobile.

## What Afterglow adds

Everything in Radiant Lyrics, plus the patches below. Each one can be turned on or off in the Manager before patching.

<p align="center">
  <img src=".github/assets/smooth-lyrics.webp" width="300" alt="Lyrics lighting up word by word over a moving background">
  <br>
  <em>Smooth Lyrics and Beat Pulse</em>
</p>

| Patch | What you get | Works on |
| --- | --- | --- |
| [Karaoke](#karaoke) | Turn the singer down in any song, live | Snapdragon, Exynos and Tensor |
| [Smooth Lyrics](#smooth-lyrics) | Another style for Radiant's syllable lyrics | Any phone |
| [Beat Pulse](#beat-pulse) | A player background that moves with the music | Android 13 or later |
| [Nothing Mode](#nothing-mode) | A player that looks like part of Nothing OS | Nothing phones |
| [Discord Rich Presence](#discord-rich-presence) | What you listen to, on your Discord profile | Any phone with Discord |
| [Bluetooth seek](#bluetooth-seek) | Skip 10 seconds from your headphones | Headphones that send those keys |

### Compatible with meowarex's patches

Both sets of patches are made to live together in the same patched TIDAL. Choose any mix of them in Afterglow Manager.

- **meowarex's patches are not modified.** Everything in [`patches/`](patches), and the source of the Radiant Lyrics
  extensions, is the same as in the [original repository](https://github.com/meowarex/rl-mobile).
- Afterglow's patches are separate files, applied after meowarex's and on top of them.
- If one of them no longer fits a new version, the part that does not fit is skipped and meowarex's patch stays as it
  is. Karaoke is the exception: patching stops, and works again with Karaoke turned off.
- Smooth Lyrics and Radiant's Rising Words and Lyrics Glow are two styles for the same syllable lyrics, so only one shows
  at a time. Pick the one you like: with Smooth Lyrics off, Radiant's effects work as always.

What did change is the Manager app, which needed some edits to list and apply the extra patches and to update from this
repository.

### Karaoke

Splits the song into lead vocals, backing vocals and instrumental while it plays. Each part has its own volume, mute
and solo in a menu on the player.

<p align="center">
  <img src=".github/assets/karaoke-menu.png" width="360" alt="Karaoke menu with lead vocals, backing vocals and instrumental">
</p>

- The separation runs on your phone's NPU. Your music is not uploaded anywhere.
- Needs a recent Snapdragon, Exynos or Tensor chip. MediaTek is not supported yet.
- Download the two models once in the Manager, and keep the Manager installed: it does the separating.

### Smooth Lyrics

An optional style for the syllable lyrics of Radiant Lyrics, and only possible thanks to them. The lyrics, their timing
and the duets come from the Radiant Lyrics API, which is made and run by meowarex and is not part of this fork.

Light runs through each word with a soft edge, words rise as they are sung, held notes glow, and lines follow one
another when the lyrics move on.

- Adjustable: edge softness, word lift, glow, brightness of unsung words, line fade, line change and sync.
- Works with Syllable sync. Word and Line sync, translations and right-to-left text use Radiant's style.
- Prefer Radiant's style for everything? Turn this patch off.

### Beat Pulse

Turns the cover into a moving background that follows the bass, the voice and the hits of the song. Its brightness,
blur and contrast are chosen for each cover.

- Adjustable: strength and sync. Bluetooth delay is compensated when Android reports it.

### Nothing Mode

Only offered on Nothing phones. It uses the typefaces that are already on your phone for the title, artist and times,
and can draw the Beat Pulse background with dots: as an accent, white or coloured. **Uncapped 120 Hz** is a separate
patch that keeps TIDAL at the fastest refresh rate, at the cost of some battery.

### Discord Rich Presence

Shows the track, artist and cover on your Discord profile through the Discord app on your phone. It never asks for your
Discord password or token.

- Off by default, because it makes public what you listen to. You can also switch it off in TIDAL's settings.
- Adjustable: status text, paused state, artist picture and a button to the playlist, if it is public.

### Bluetooth seek

Fast forward and rewind 10 seconds with headphones and car controls that send those Bluetooth keys. On Nothing
Headphone (1), holding the paddle goes through the Nothing X app instead, which needs notification access.

## What it does?

This project adds ALLOT of completely Optional & Customisable Patches/Integrations to TIDAL on Android (iOS SoonTM).
Every Patch & Integration can be disabled/enabled & adjusted exactly how you want TIDAL to feel/look <3

### Patches:

- Insane Customisation of the Player Backdrop
- Higher quality lyrics from more providers (WIP)
- Progress pill overlay in lyrics mode (restored from old UI)
- Keeps lyrics controls visible
- One-handed player controls
- Redesigned mini-player with gestures
- Word Level Lyrics (Word by Word) <3
- Syllable Level Lyrics (Syllable by Syllable) <3
- Animated Covers
- Crossfade (Unlocks hidden built in functionality)

### Integrations

- Waze | Control TIDAL playback from Waze
- Pebble Watch | Synced lyrics (Line, Word or Syllable) & playback controls on your Pebble

### Disclaimer

This project is not affiliated with TIDAL in any way. Use at your own risk.
- I can't guarantee using this project won't result in any platform enforcement **(Bans)**

## Installation

### Batteries <3
- Phone of some unknown description
- The smallest amount of brain damage
- Android 7.0+ & >340 DPI
- Internet
- Paid TIDAL Account

### Steps
1. Download `rl-karaoke-manager.apk` from the [latest release](https://github.com/itzzexcel/rl-mobile/releases/latest)
2. Install it (allow unknown sources if prompted)
3. Open the Manager & follow the instructions in the app
4. Install the patched TIDAL APK when prompted
5. You might need to disable Play Protect (might not be required so just ignore if you don't see a warning prompt)

## Building from Source

```bash
git clone https://github.com/itzzexcel/rl-mobile
cd rl-mobile/Manager
./gradlew :app:assembleDebug
```

## How Patching Works

The Manager downloads the TIDAL APK, disassembles it with baksmali, applies each `.patch` file in `patches/` as a unified diff against the matching smali class, reassembles, and repacks the APK.

Each patch file targets a specific class via its `--- a/` header — the filename itself is just for readability.

## Contributing Patches

### Adding a new patch

1. Disassemble TIDAL with apktool:
   ```bash
   apktool d tidal.apk -o tidal-src
   ```

2. Copy the target smali file and edit it:
   ```bash
   cp tidal-src/smali_classesX/com/tidal/.../Target.smali Target.smali.orig
   # make your changes to Target.smali
   ```

3. Generate the patch:
   ```bash
   diff -u Target.smali.orig Target.smali \
     --label a/com/tidal/.../Target.smali \
     --label b/com/tidal/.../Target.smali \
     > patches/my-feature.patch
   ```

4. Test it applies cleanly:
   ```bash
   cp Target.smali.orig Target.smali
   patch -p1 < patches/my-feature.patch
   ```

### Rules for patches
- The `--- a/` header must be the full smali class path relative to the dex root (e.g. `com/tidal/android/feature/...`)
- Patches apply sequentially in filename order — if your patch touches a file another patch already modifies, make sure the context lines still match after the prior patch
- No new helper classes — the patcher only edits existing APK classes
- Keep patches focused: one feature per file
- Comment EACH patch line on the end with a simple 1-5 word description of what it does/or is for
- Make sure the patch file name is descriptive of what it does

### The Kawarp extension (generated smali)

`patches/extension/radiant/Kawarp.smali` and `patches/extension/dev/kawarp/KawarpEngine.smali`
are **generated don't hand-edit them**. The engine comes from the
[Kawarp-AGSL](https://github.com/meowarex/kawarp-agsl) library, which the build tooling expects
cloned inside `tools/` (the clone is gitignored):

```bash
git clone https://github.com/meowarex/kawarp-agsl tools/kawarp-agsl
```

To change the TIDAL hooks, edit `tools/kawarp-build/src/radiant/Kawarp.java`. to change the
effect itself, PR the Kawarp-AGSL repo. Then regenerate and commit the refreshed smali:

```bash
./tools/kawarp-build/build.sh
```

### Submitting
Fork the repo, add your patch to `patches/`, and open a PR describing what it changes and why.
- Patch PR should be prefixed with `[patch]` in the title

## Licence

Licensed under **GPL-3.0** ([`LICENSE`](LICENSE)), subject to the Section 7 additional terms in
[`ADDITIONAL-TERMS.md`](ADDITIONAL-TERMS.md). In summary:

- **Copyleft:** you may use, modify, and redistribute this code, but any distributed version must
  remain open source under GPL-3.0 and state that it has been modified.
- **Attribution:** public projects using or derived from this code must credit it in their README
  and prominently within the application, linking to [radiant-lyrics.org](https://radiant-lyrics.org)
  or [this repository](https://github.com/meowarex/rl-mobile).

> [!CAUTION]
> **Hosted services are not covered by this licence.** The `api.radiant-lyrics.org` and
> `api.atomix.one` endpoints, and any credentials contained in this code, are for use by the
> official builds only. Third-party use is not permitted and is actively enforced. Forks must
> remove all references to these services. See [`ADDITIONAL-TERMS.md`](ADDITIONAL-TERMS.md).

"Radiant Lyrics" is the project's name — please pick your own for a fork, so users can tell
them apart.

Third-party components and their licences are listed in [`THIRD-PARTY.md`](THIRD-PARTY.md). The
TIDAL app itself is not covered by this licence and remains the property of its owners.

## Credits

[meowarex](https://github.com/meowarex) — [Radiant Lyrics](https://radiant-lyrics.org), the project this fork is built
on, and the Radiant Lyrics API that provides the lyrics

Inrixia — TidaLuna framework, and the idea and design of Discord Rich Presence, from the
[DiscordRPC](https://github.com/Inrixia/luna-plugins/tree/master/plugins/DiscordRPC) plugin

[Ultimate Vocal Remover](https://github.com/TRvlvr/model_repo) — the MDX-Net models that Karaoke uses

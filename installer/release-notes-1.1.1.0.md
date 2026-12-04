# Worn Vinyl 1.1.1.0

Your track played back off a worn record. A stereo effect for macOS, as a
**VST3** and an **Audio Unit**, and for Windows as a **VST3**. Free software
under the GNU GPL, version 3 or later.

## What changed since 1.1.0.0

- **Windows.** The first release with the Windows VST3 alongside the Mac
  version: the same plug-in, the same version number, and projects open on
  either system with their settings.

- **Hosts that report the song position oddly: no more buzz, and the disc
  turns.** In Cakewalk Sonar, turning Dust up gave a steady buzz instead of
  crackle, and the turntable screen stood still. Sonar's song position does
  not move on block by block the way the plug-in expected, so it took every
  block for a jump in the song and started the record over each time: the
  same few milliseconds of crackle, repeated many times a second. Now a
  position it can't follow is ignored, and the record turns on its own
  clock. Hosts that report the position properly behave exactly as before:
  the same passage still gets the same scratches on every play, loop and
  bounce. Checked in Sonar, Cubase and Reaper on Windows, and SimpleDAW,
  Cubase and Reaper on the Mac.

**Projects and presets from 1.0.0.0 and 1.1.0.0 open unchanged.** No
parameters were added or removed, and the sound in other hosts is the same.

## What it is

- **The decade's sound.** Era picks the 1920s, 1940s, 1950s, 1960s or 1970s:
  the recording chain's bandwidth (180 Hz – 3.2 kHz for an acoustic 78, up to
  20 Hz – 18.5 kHz for a 1970s LP), its resonances, the cutting lathe's
  saturation, and mono or stereo. Disc chooses shellac or vinyl in the 1950s.
- **The disc turns**, at 78 or 33⅓ rpm or whatever Speed sets, and its faults
  come round once a turn: **Scratches** (the needle can stick and skip above
  60 %), **Dust** (crackle, hiss, rumble), **Wow**, **Flutter** and **Warp**.
- **Player**: the surface noise as a player of the period heard it, or as a
  modern turntable hears it.
- **Speaker**: what it all comes out of — a 1920s horn gramophone, a 1940s
  2-inch speaker, a 1950s 3-inch, a 1960s 6-inch with a tweeter, a 1970s
  hi-fi 3-way, or Off (the line out).
- **Mix** and **Output**, and a turntable screen showing the disc, its
  scratches and the needle.

## Installing on a Mac

Download `WornVinyl-1.1.1.0.pkg` and open it. The installer offers each format
separately:

    /Library/Audio/Plug-Ins/VST3/WornVinyl.vst3
    /Library/Audio/Plug-Ins/Components/WornVinyl.component

It installs over 1.0.0.0 and 1.1.0.0. Quit your DAW first - a running host
holds the old copy open. Signed with a Developer ID and notarised by Apple,
so it installs without any Privacy & Security detour.

Requires **macOS 12 or later**; runs natively on Apple silicon and Intel Macs.

## Installing on Windows

Download `WornVinyl-1.1.1.0-windows-setup.exe` and run it. It installs the
plug-in into

    C:\Program Files\Common Files\VST3\WornVinyl.vst3

over any earlier copy, and adds an uninstaller (Settings > Apps). Quit your
DAW first, then rescan plug-ins. The installer is not signed by a certificate
Windows knows, so SmartScreen may say "Windows protected your PC": choose
**More info**, then **Run anyway**.

Or, without the installer: download `WornVinyl-1.1.1.0-windows-vst3.zip`,
unzip it, and copy the whole `WornVinyl.vst3` **folder** (not just the file
inside it) to `C:\Program Files\Common Files\VST3`. If Windows blocked the
download, right-click the zip > Properties > **Unblock** before unzipping.

Requires **64-bit Windows 10 or 11**. No Visual C++ runtime needed.

## Things that will look like bugs and are not

* **The record turns only while the song plays.** Stopped, the crackle, wow
  and flutter stop with it; the music still passes so a track can be
  monitored. Every start and loop sets the disc from the song position, so the
  same passage gets the same scratches every time.
* **A latency test reads a little more or less than 12 ms.** The plug-in
  reports 12 ms (576 samples at 48 kHz) and the host lines the track up by it.
  Wow and flutter move the timing either side of that - that is what wow is -
  so a single measurement lands anywhere in about ±1 ms. With Wow, Flutter and
  Warp at 0 it measures 12 ms.
* **The older speakers are mono**, as one speaker in one cabinet is. Only the
  1970s 3-way plays in stereo.
* **The Disc switch is locked outside the 1950s.** The 1920s and 1940s were
  shellac and the 1960s and 1970s vinyl; only the 1950s had both.
* **Under Logic, the About box's host may read "out-of-process Audio Unit
  service".** Logic, GarageBand and MainStage can run an Audio Unit in a
  separate helper process, and that helper is what the plug-in finds itself
  in.

## Known gaps

* **No factory presets yet.**

## Uninstalling

On Windows, from Settings > Apps (or delete the `WornVinyl.vst3` folder if you
copied it in by hand). On the Mac a `.pkg` never will, so:

```sh
sudo rm -rf /Library/Audio/Plug-Ins/VST3/WornVinyl.vst3
sudo rm -rf /Library/Audio/Plug-Ins/Components/WornVinyl.component
```

## Checksum

The Mac package (the Windows files' checksums follow, from the build that
made them):

```
SHA-256: 064bf7441426d2a58137b6df61be23fa9b6ff58c9525a8c894e203722fd5289f
```

---

Copyright 2026 A. E. Cobley. GNU GPL v3 or later; see `LICENSE` and `NOTICE.md`.
VST is a registered trademark of Steinberg Media Technologies GmbH.

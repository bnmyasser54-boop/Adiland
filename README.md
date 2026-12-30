# Adiland

**Adiland** is a personal fork of [Arwiland](https://github.com/derisamedia/Arwiland) — a native Dynamic Island / Living Notch for Windows 10/11 (and Linux), rendered with `tiny-skia` + `fontdue` and wired straight into Win32 / WinRT (SMTC media, CoreAudio volume, WinRT notifications, layered transparent overlay).

> Version 1.0.0 · Windows 10/11 (x64) primary target

---

## What Adiland adds on top of Arwiland

| Feature | Details |
| :--- | :--- |
| **Tools tab** | New 7th tab. Left card: a stopwatch with Start / Pause / Reset and a live status chip. Right column: a **sleep timer** (15m / 30m / 60m / Off — pauses playback when the countdown hits zero) and a world clock (Cairo · London · New York · Tokyo). |
| **Media tab equalizer** | A 16-bar animated equalizer strip on the player card — it dances with `wave_phase` while a track plays and settles to calm low bars when paused. |
| **Now Playing toast** | When the track changes, the island shows a small "Now Playing" toast with the song and artist · album. It is toast-only, so it never clutters the Notif history. |
| **Do Not Disturb** | A crescent-moon button in the expanded header. While on, notification toasts are silently dropped and the island stays quiet — every notification still lands in the **Notif** history tab. |
| **English by default** | Fresh installs start in English (Indonesian is still available in Settings). |
| **Full rebrand** | Window class `AdilandOverlayClass`, single-instance mutex, config folder `%APPDATA%\adiland`, installer, icon, user agent and log prefix. |

Everything else from Arwiland is kept:

- **Three themes** — Classic (Atoll-style AMOLED), Material 3, Material 3 Glass, plus dynamic album-art color and 9 accent palettes.
- **Media & lyrics** — SMTC/MPRIS control, album art, 13 synced lyric providers, karaoke word sweep, wavy seek bar, audio visualizer.
- **Pixel-style weather card** (Open-Meteo) when nothing is playing.
- **Live telemetry** — CPU / RAM arc gauges, volume slider, battery pill, uptime.
- **Notifications** — live toast inside the notch, notification center with unread badge.
- **Focus** — Pomodoro timer + reminder alarm.
- **To-Do list** and **File Shelf** (quick file shortcuts).
- **Prayer times** (optional tab) with city search and countdown.
- **Idle Eyes** — animated companion eyes when the notch is idle.
- **Volume / brightness OSD**, shrink-on-maximize, top/bottom docking, spring animations.

---

## Download

Grab the latest build from the [Releases](../../releases/latest) page:

| File | Use |
| :--- | :--- |
| `Adiland-Windows-x64-Setup.exe` | Installer — Start Menu + Desktop shortcut, uninstall entry |
| `Adiland-Windows-x64-Portable.zip` | Portable folder with `adiland.exe` + README |
| `Adiland-Windows-x64.exe` | Single portable executable, no install |

The build is produced by GitHub Actions on `windows-latest` (MSVC) on every push to `main`, and published as a release automatically.

---

## Build from source

```powershell
git clone https://github.com/bnmyasser54-boop/Adiland.git
cd Adiland
cargo build --release
.\target\release\adiland.exe
```

Linux (X11) still builds from the same sources:

```bash
cargo build --release
./run.sh
```

---

## Controls

| Interaction | Action |
| :--- | :--- |
| Hover / click the notch | Expand the panel (also wakes sleeping Idle Eyes) |
| Click the top bar while expanded | Collapse back to the compact bar |
| Right-click the notch | Play / pause the active media |
| Scroll | Scroll Notif / Todo / Shelf lists, switch Media sub-tabs |
| Drag seek / volume / brightness bars | Seek, set system volume, set brightness |
| Header buttons | Settings · Pin · **Do Not Disturb (moon)** · Quit |
| `Esc` | Exit a text input, or collapse the panel |

---

## Credits & license

Original project: **Arwiland** by Siti Arwiyah, S.Kom — MIT licensed. Adiland keeps the same MIT license and adds the changes listed above.

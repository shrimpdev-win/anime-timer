<div align="center">

<img src="docs/screenshots/anime-timer-icon.png" width="112" alt="Anime Timer icon">

# Anime Timer

A free, offline frame stopwatch for animators on Windows — measure action timing in seconds + frames with custom FPS, lap records, always-on-top mini window, and global hotkeys.

[![Download — shrimpdev.win](https://img.shields.io/badge/Download-shrimpdev.win-FF7A59)](https://shrimpdev.win/en/programs/anime-timer/)
[![Checks](https://github.com/shrimpdev-win/anime-timer/actions/workflows/check.yml/badge.svg)](https://github.com/shrimpdev-win/anime-timer/actions/workflows/check.yml)
[![License: GPL-3.0-only](https://img.shields.io/badge/license-GPL--3.0--only-blue)](LICENSE)
[![Version](https://img.shields.io/badge/version-0.1.0-informational)](https://shrimpdev.win/en/programs/anime-timer/)
![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)
![Stack](https://img.shields.io/badge/stack-Tauri%202%20%C2%B7%20Rust-24C8DB)
![Languages](https://img.shields.io/badge/UI-%ED%95%9C%EA%B5%AD%EC%96%B4%20%C2%B7%20English%20%C2%B7%20%E6%97%A5%E6%9C%AC%E8%AA%9E%20%C2%B7%20%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-lightgrey)

**[Official Website & Windows Download (shrimpdev.win)](https://shrimpdev.win/en/programs/anime-timer/)**

**English** | [한국어](README.ko.md)

</div>

<p align="center">
  <img src="docs/screenshots/anime-timer-laps.png" alt="Anime Timer measuring seconds and frames at 24fps with lap records">
</p>

## Download and install

Get the official Windows 10/11 installer from the official site:

- English: https://shrimpdev.win/en/programs/anime-timer/
- 한국어: https://shrimpdev.win/ko/programs/anime-timer/
- 日本語: https://shrimpdev.win/ja/programs/anime-timer/
- 简体中文: https://shrimpdev.win/zh/programs/anime-timer/

The installer sets up Anime Timer for the current user (no administrator rights required). Launch the app, choose your target FPS in the top-left corner (default 24fps), and start timing.

| Switch FPS on the fly | Settings & global hotkeys |
|---|---|
| ![Recalculating elapsed time and laps at 30fps](docs/screenshots/anime-timer-frames.png) | ![FPS, custom hotkeys, global shortcut toggle, and language settings](docs/screenshots/anime-timer-settings.png) |

## Features

- **Seconds + frames at a glance:** Displays elapsed time in `sec + frame` format (e.g., `1 + 3` at 24fps), total frame count (`27F`), and standard clock time simultaneously.
- **Preset & custom FPS (1–240):** Pick 12, 24, 30, or 60 fps—or enter any integer from 1 to 240. Changing FPS recalculates your current time and all recorded laps instantly.
- **Lap recording & one-click copy:** Mark key poses or dialogue beats with lap records showing split and cumulative frames, then copy the formatted table to your clipboard.
- **Always-on-top compact window:** Pin the lightweight frameless window beside your drawing or animation software and resize it freely.
- **Customizable & global hotkeys:** Configure start/pause, lap, and reset keys—and optionally enable system-wide global shortcuts so you can time actions without leaving your drawing app.
- **100% offline, 4 UI languages:** No account, no telemetry, no network calls. Supports Korean, English, Japanese, and Simplified Chinese.

## Build from source

Prerequisites: Windows 10/11, [Node.js](https://nodejs.org/) 20+, [Rust](https://rustup.rs/) (stable), and WebView2 Runtime.

```powershell
npm ci
cargo check --manifest-path src-tauri/Cargo.toml
npm run dev
```

To build a release bundle locally:

```powershell
npm run build
```

## License

Copyright © 2026 shrimpdev.

Licensed under the GNU General Public License v3.0 only ([LICENSE](LICENSE)).

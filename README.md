<p align="center"><a href="https://alexbeavs-ps1-ports.github.io/psxrecomp-ports/"><img src="https://raw.githubusercontent.com/alexbeavs-ps1-ports/psxrecomp-ports/main/docs/assets/alexbeav-ps1-recomps-banner.png" alt="Alexbeav's PS1 Recomps" width="100%"></a></p>

# Resident Evil 2  Recompiled

<!-- retcomm-readme-metrics -->
[![GitHub downloads (all assets, all releases)](https://img.shields.io/github/downloads/Alexbeav/resident-evil-2-recomp/total)](https://github.com/Alexbeav/resident-evil-2-recomp/releases)
[![GitHub downloads (latest release)](https://img.shields.io/github/downloads/Alexbeav/resident-evil-2-recomp/latest/total)](https://github.com/Alexbeav/resident-evil-2-recomp/releases/latest)
[![GitHub release](https://img.shields.io/github/v/release/Alexbeav/resident-evil-2-recomp)](https://github.com/Alexbeav/resident-evil-2-recomp/releases/latest)
<!-- /retcomm-readme-metrics -->

Static recompilation of **Resident Evil 2** built on
[psxrecomp](https://github.com/mstan/psxrecomp) and
[recomp-ui](https://github.com/mstan/recomp-ui).

| | |
|---|---|
| Players | 1 |
| Region | USA |
| Publisher | Capcom |
| Year | 1998 |

Scaffolded with the New Project Layout. See
`psxrecomp/docs/GAME_PROJECT_SETUP.md` for the full flow.

<!-- release-standard:bios -->
**BIOS:** SCPH-1001 (USA) retail BIOS, 524288 bytes, SHA-256 `71af94d1e47a68c11e8fdb9f8368040601514a42a5a399cda48c7d3bff1e99d3`. Supply your own dump; releases do not use OpenBIOS.
<!-- /release-standard:bios -->

## Status

Version 0.2.0 joins the two scenarios into one game. Disc 1 starts Leon and
disc 2 starts Claire. Both are built in one installation and share one
memory card folder. In Retro Launcher, choose the disc under Play.

Version 0.1.0 shipped Leon alone; Claire was the separate repository
`resident-evil-2-claire-recomp`. Results for each version are in its
[release notes](https://github.com/alexbeavs-ps1-ports/resident-evil-2-recomp/releases).

- Not claimed: full-game completion, audio fidelity or multiplayer. Setup and gameplay reports from Linux, macOS and Steam Deck are welcome.

## Layout

| Path | What it holds |
|---|---|
| `set.toml` | The set: its programs, which disc boots which, the shared BIOS |
| `CMakeLists.txt`, `codegen_setup.c/.h` | The set's setup program (`psxrecomp/tools/program_set.py init-host`) |
| `programs/leon/` | Leon's project (SLUS-00748) |
| `programs/claire/` | Claire's project (SLUS-00756) |

<!-- retcomm-readme-launcher -->
## RetComM Launcher

You can run this title **standalone** (release zip + the built-in recomp-ui
Generate & Build flow), or manage installs, updates, ROM/BIOS wiring, and queued
builds more intuitively with
**[RetComM Launcher](https://github.com/TechnicallyComputers/RetComM-Launcher)** —
the Retro Compilation Manager hub for self-compiling recomps.

[Downloads](https://github.com/TechnicallyComputers/RetComM-Launcher/releases) ·
[Full README & features](https://github.com/TechnicallyComputers/RetComM-Launcher#readme)

<p align="center">
  <img src="https://raw.githubusercontent.com/TechnicallyComputers/RetComM-Launcher/main/docs/screenshots/hub-and-game-launcher.png" alt="RetComM hub with a background build, next to a title’s recomp-ui launcher" width="720">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/TechnicallyComputers/RetComM-Launcher/main/docs/screenshots/queue-and-background-build.png" alt="Background cmake build with titles queued" width="720">
</p>

RetComM checks for updates, rebuilds with existing build data when possible,
shares the portable toolchain used by per-title launchers, and automates
BIOS/ROM/save plumbing so you are not stuck repeating each game’s wizard by hand.
<!-- /retcomm-readme-launcher -->

## Legal

You must own the original game. Disc images under `disc/` are gitignored and
must never be committed. Retail BIOS dumps are not redistributed. OpenBIOS is not used: first-run
Generate needs your own legally dumped SCPH-1001 image.

Default app icon: `assets/psxrecomp.ico` (and `.png` / `.svg`) — RetComM-themed controller mark from `psxrecomp/assets/`. Windows builds embed it via `APP_ICON`.

Optional box art under `launcher_assets/img/` may come from
[libretro-thumbnails](https://github.com/libretro-thumbnails/libretro-thumbnails)
(`Named_Boxarts`); see `BOXART_SOURCE.txt` when present.

## Quick start (dev)

```bash
git submodule update --init --recursive
./psxrecomp/tools/ci/build_emitters.sh
python3 psxrecomp/psxrecomp_cli.py generate --config set.toml   --set-disc 1="disc/<disc 1>.cue" --set-disc 2="disc/<disc 2>.cue"
python3 psxrecomp/psxrecomp_cli.py rebuild --config set.toml --build-dir build-release
```

`build-release/` then holds `Resident_Evil_2_Leon` and `Resident_Evil_2_Claire`
with one shared `saves/` folder.

## Symbols

Progressive map: each program's `symbols.toml` → `python3 tools/sync_symbols.py` →
`psx_symbols.h` (`PSX_FN_*`). See `psxrecomp/docs/SYMBOLS.md`.

## Framework pins

Submodule gitlinks (`psxrecomp`, optional `recomp-ui`, nested `recomp-net`)
are authoritative. `framework_pins.txt` is an optional scaffold snapshot;
release CI logs SHAs with `record_pins.sh` but builds whatever the gitlinks
resolve to. Bump submodules deliberately — do not float on `main`/`master`
in release CI.

<!-- retcomm-readme-raid -->
---

<p align="center">
  <sub><b>R.A.I.D. — Retro AI Development</b> · a Discord for AI-assisted retro reverse-engineering, decomp &amp; recomp</sub>
</p>

<p align="center">
  <a href="https://discord.gg/Ad9BwSzctP"><img src=".github/raid-discord.png" alt="Join the Retro AI Development (R.A.I.D.) Discord" width="200"></a>
</p>
<!-- /retcomm-readme-raid -->

## Development history

Older source and separate candidates are preserved as fixed tags. See [the archive and recovery instructions](programs/leon/docs/BRANCH_ARCHIVE.md).

## About this project

This hobby project uses substantial AI assistance. Source checks and recorded tests determine which changes are accepted. Game acceptance remains limited to the evidence recorded for each program.

<!-- framework-pin -->
**Framework:** `psxrecomp` and `recomp-ui` are submodules pinned to psxrecomp pin I 0.1.23 plus the one-window set launcher (psxrecomp `75c035e`, recomp-ui `5302f1f`).
<!-- /framework-pin -->

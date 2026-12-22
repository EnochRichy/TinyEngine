# TinyEngine camera projects on Microchip MCUs

Person presence, person detection and person counting with an OV7670 camera, using
MCUNet models and the TinyEngine runtime. Each folder is a complete firmware project.

## Which folder do I need?

### PIC32CZ CA90 (`ca90/`)

| Folder | What it does | Model input | Speed | Board status |
|---|---|---|---|---|
| `presence-vww0` | Person / no person | 64x64 | under 70 ms inference | Working |
| `presence-vww1` | Person / no person, larger model | 80x80 | not measured | Stored test images pass (6/6); live camera test not recorded |
| `presence-3class` | Background / person / dog | 64x64 | not measured | **Not yet tested on a board** |
| `detection-128x96` | Person boxes | 128x96 | 88 ms per cycle | Working |
| `detection-160x128` | Person boxes | 160x128 | 148 ms (7 FPS) | Working |
| `counting-128x96` | Tracks and counts people | 128x96 | not recorded | Working |
| `counting-160x128` | Tracks and counts people | 160x128 | not recorded | Working with one person |

Speeds and board status come from the commit messages and project notes, and were not
measured again for this release.

### SAM E54 (`same54/`)

| Folder | What it does | Model input | Board status |
|---|---|---|---|
| `presence-3class` | Background / person / dog, with the camera synchronization fix | 64x64 | Working, clean image confirmed |
| `presence-vww0` | Person / no person | 64x64 | Not recorded |
| `presence-vww1` | Person / no person, larger model | 80x80 | Not recorded |

### Power measurement (`power/`)

These run without a camera.

| Folder | Board | What it does |
|---|---|---|
| `pm_wakeup_rtc` | PIC32CX SG41 | Microchip's sleep and RTC wake-up example, the starting point |
| `vww_pm_rtc` | PIC32CX SG41 | Presence model at 2 FPS with standby between frames; results in its `REPORT.md` |
| `vww_pm_rtc_same54` | SAM E54 | Same test, for a direct comparison |

### Everything else

| Folder | Contents |
|---|---|
| `training/` | Dataset, training, export and code generation scripts for the 3-class model, with run results |
| `tinysrc/` | TinyEngine source and code generator |
| `hardware/` | OV7670 adapter board design, Gerbers and pin mapping |
| `docs/` | TinyML course slides and error notes |

## Building

- **`ca90/` and `same54/`**: open the variant's folder, not the repo root, in VS Code with the
  MPLAB extensions. The SAM E54 projects also include an MPLAB X project (`SAME54_OV7670.X`).
  `same54/presence-vww1` has no VS Code settings, so use its MPLAB X project or CMake.
- **`power/`**: open the `.X` project under `firmware/` in MPLAB X.

The `ca90/` CMake files name XC32 v4.60. With another version, change the compiler path in
`cmake/ML_OV7670_GFX/default/.generated/`, or let the MPLAB extension regenerate those files.
The SAM E54 and power projects use XC32 v5.10. The CMake and make files also contain absolute
device pack and tool paths from the original PC, which the MPLAB tools regenerate.

### Build check, 22 December 2026

Command-line builds with XC32 v5.10. These show that the code compiles and links, not that
it runs on a board.

| Projects | Result |
|---|---|
| All seven `ca90/` projects | Built, with the compiler path changed from v4.60 to v5.10 for the check |
| `same54/presence-3class`, `same54/presence-vww0` | Built |
| `same54/presence-vww1` | **Not checked** |
| `power/pm_wakeup_rtc`, `power/vww_pm_rtc` | **Not checked**: the command-line setup lacked an MPLAB X tool (`gnumkdir`), so nothing was compiled |
| `power/vww_pm_rtc_same54` | **Not checked** |

## Known limits

- The camera synchronization fix (stripes and speckles) is only in `same54/presence-3class`.
  The two `ca90/counting-*` projects have an earlier fix for corrupted frames at startup.
  No other project has either fix.
- Some notes (`CONTEXT.md`, `training/README.md`) still use folder paths from before this
  reorganization. The `CONTEXT.md` in the detection and counting folders was carried over
  from the presence project and does not describe those projects.
- The training datasets are not included.

## Branches

`release` has the working version of every project. The `archive/` branches keep the
development history. Person detection at 96x96 (69 ms) is at the tag `detection-96x96-69ms`.

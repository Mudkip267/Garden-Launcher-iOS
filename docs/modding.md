# 🧩 Modding Guide

[← Back to README](../README.md)

Garden Launcher bundles **SMAPI 4.5.2** (LGPL-3.0) and a native in-game **Mod Garden** manager so you never need a PC to install, organize, or configure mods.

---

## Opening Mod Garden

- **In-Game**: **Double-tap with 3 fingers** anywhere on the screen.
- **No Restart Button Needed**: After installing or toggling mods, simply swipe up to close the app from the iOS App Switcher and reopen it so SMAPI loads your changes cleanly.

---

## Installing Mods (Zero Manual Unzip)

1. Download PC **1.6-compatible** mods from [Nexus Mods](https://www.nexusmods.com/stardewvalley), [ModDrop](https://www.moddrop.com/stardew-valley), or GitHub.
2. Open **Mod Garden → Install**.
3. Tap **Pick Mod Files** (supports `.zip`, `.rar`, `.7z`, `.tar.gz`, `.xnb`) or **Pick Mod Folder** — you can select multiple archives at once!
4. Review the parsed mod preview (including automatic dependency & conflict checks) and tap **Install All**.
5. Need to revert? Tap **Undo** right after installing to restore the previous state cleanly.

> [!TIP]
> Always download the **PC (Stardew Valley 1.6)** version of mods — **not** Android/Mobile builds! Garden Launcher automatically warns you if a package targets Mobile/Android.

---

## Understanding 0% JIT Compatibility

Garden Launcher runs on stock iOS via **.NET 8 Mono Interpreter (0% JIT)**:
- ✅ **100% Supported**: Content Patcher (`[CP]`) packs, Farm Type Manager, SpaceCore, Custom NPCs, Expansions (e.g. Stardew Valley Expanded, Ridgeside Village), UI/Portrait/Recolor packs, i18n translations, and standard SMAPI C# mods.
- ⚠️ **Harmony Dynamic Detours**: C# mods relying exclusively on runtime Harmony patches (e.g. *Portraiture* / *HD Portraits*) cannot inject native JIT code on stock iOS. Their SMAPI events still run safely without crashing, and for villager portraits we recommend standard **`[CP]` Content Patcher portrait packs**.

---

## Power Tools Inside Mod Garden

- **Library Tab**: Toggle individual mods ON/OFF, search/filter, edit **`config.json`** directly with a native UI editor (no typing JSON!), save/switch **Mod Profiles** (*All ON*, *Safe Mode*, or custom sets), and run **Fix APFS Case** for mods with mismatched upper/lowercase asset paths.
- **Conflict Diagnostics**: Automatically scans active mods + `SMAPI-latest.txt` for missing dependencies, duplicate `UniqueID`s, Content Patcher `Action: Load` overlaps, and portrait conflicts.
- **Console Log Tab**: Inspect live `SMAPI-latest.txt`, `engine-latest.log`, and `launcher-boot.log` right on your device with error filtering and 1-tap share/copy.

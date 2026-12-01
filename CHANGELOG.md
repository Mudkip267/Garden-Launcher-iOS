# Changelog

All notable changes to **Garden Launcher iOS** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/).

---

## [2.0.2] — 2026-12-01

### ✨ Added
- **Restored Dedicated Dual-IPA Builds (`iOS 14–18` & `iOS 26–27+`)**:
  - **`Garden-Launcher-2.0.2-iOS14-18.ipa`** (`MinimumOSVersion = 14.0`, `--no-scene` Classic `UIApplicationDelegate`, compiled cleanly with `-Wall -Wextra -Wunguarded-availability-new` at `0 warnings`) for rock-solid compatibility on **iOS & iPadOS 14.0 – 18.x**.
  - **`Garden-Launcher-2.0.2-iOS26-27.ipa`** (`MinimumOSVersion = 16.0`, modern `UIApplicationSceneManifest` + `SDVSceneDelegate` + `UIDesignRequiresCompatibility`) for mandatory Apple Scene compliance on **iOS & iPadOS 26.0 – 27+**.
  - Added an automatic **iOS 14 SF Symbols fallback map** inside `sfIcon(...)` (`ModGarden/AppleTheme.m`) covering all 16 modern iOS 15–17 symbols so every icon renders crisply on iOS 14 & iOS 15 with zero blank icons.

### 🔄 Changed
- Updated Mod Garden's built-in Update Checker (`ModGarden/Garden.m` & `ModGarden/main.m`) to automatically detect the device's iOS version (`< 26` vs `>= 26`) and recommend the exact matching IPA (`ios14_url` vs `ios26_url`).
- Synchronized GitHub READMEs, Documentation Hub, GitHub Pages portal, `version.json`, and Discord community channels to clearly offer both official builds (`iOS 14–18` & `iOS 26–27+`).

---

## [2.0.1] — 2026-12-01

### ✨ Added
- **Smart Game & Mod UI Scale up to `200%` with Auto-Fit**:
  - Extended the `Game & Mod UI Scale` slider in **Mod Garden → Controls & HUD** from `75%–150%` up to **`75%–200%`**.
  - In-game HUD, clock, energy/health bars, toolbar, and dialogue boxes scale cleanly all the way up to `200%`.
  - Tall PC and Mod menus (`GameMenu`, `ShopMenu`, `ItemGrabMenu`, `CJB`, `GMCM`, etc.) automatically auto-fit to the device's physical BackBuffer height (`ComputeSafeMenuMaxUiScale()`) so close `(X)` buttons and bottom inventory rows never clip off-screen.

### 🐛 Fixed
- **100% English / Vietnamese Coverage During Boot Loading & In-Game C# UI**:
  - Fixed the initial 2% native constructor stage (`Embedded.m`) and all 18 `SDVMobileControls` loading milestones/asset details (`ModEntry.cs`) that still displayed Vietnamese when the launcher was set to English.
  - Added live `GardenLang` sync (`Documents/.garden/sdv_lang.cfg`, defaulting to English) across `MobileControlsEngine.cs`, `MobileInventoryShopHelper.cs`, `MobileSaveSlotManager.cs`, and `PadBridge.cs` so every QuickSave toast, Shop/Crafting popup, Layout Editor button, PC Key Picker, and control-mode banner matches the launcher language immediately without restarting.
- **3-Finger Double-Tap Gesture Hint**:
  - Updated the boot loading screen hint and Quick Start guide from *"anytime"* to **"after loading completes"** (*"sau khi tải xong"*).

---

## [2.0.0] — 2026-12-01 (Global Edition)

### ✨ Added
- **Bilingual Global Support (`English` default + `Tiếng Việt`)**:
  - Dedicated first-launch language picker sheet (`SDVLanguageWelcomeViewController`) presented cleanly on first open.
  - Instant 1-tap `EN | VI` live switcher in the Mod Garden topbar and Settings/About tabs (zero restart required).
  - 100% bilingual coverage across Mod Garden, Boot Loading screen milestones, RAM HUD & alerts, Save Manager, Mod Diagnostics, Bug Reporter, and Update Checker.
- **Animated Feature Icons & Inline `ⓘ` Info Popovers**:
  - Replaced walls of small helper footnotes with clean animated SF Symbol icon badges (`SDVAnimatedIconBadge`, supporting iOS 17+ native Symbol Effects and GPU CoreAnimation presets on iOS 16–27+, respecting Reduce Motion & Low Power Mode).
  - Added floating native Apple `ⓘ` feature info popovers (`SDVFeatureInfoPopoverController`) right beside complex controls and settings.
- **Redesigned Mod Garden Layout**:
  - Streamlined into 8 clean, grouped Apple Split-View tabs (`PLAY & MODS`: Install, Library, Saves · `EXPERIENCE`: Controls & HUD, Co-op IP · `SYSTEM`: Console Log, Bug Report, About).
  - Taller `30.5pt` touch targets, uncluttered topbar (`[Title] [🌐 EN/VI] [Discord] [v2.0.0]`), and unified single bottom `Return to Game` action.
- **SMAPI / Geode-Grade GitHub Redesign & Web Portal**:
  - Brand-new bilingual `README.md` / `README.vi.md`, structured `docs/` hub, YAML GitHub Issue Templates, `CONTRIBUTING.md`, `SECURITY.md`, and an interactive GitHub Pages website (`docs/index.html`) with live GitHub Release fetching.

### 🔄 Changed
- **Single Official Universal IPA (`iOS / iPadOS 16 – 27+`)**:
  - Unified all builds into one official package: `Garden-Launcher-2.0.0-iOS.ipa` (`MinimumOSVersion = 16.0`, modern `UIApplicationSceneManifest` + `SDVSceneDelegate`).
  - `version.json` keeps legacy `ios26_url` / `ios14_url` aliases pointing to the unified IPA for seamless upgrades from `v1.1.x`.

### 🗑️ Removed
- **Dropped legacy iOS 14 & iOS 15 support** (`iOS14-18` legacy `--no-scene` build path removed).
- **Removed all abrupt Restart buttons & `_exit(0)` calls** from the Sidebar, Pure Gamepad section, and Hot-Patch confirmation alerts for safer iOS session handling.

---

## [1.1.5] — 2026-11-30

### 🐛 Fixed
- Fixed red-screen `TypeLoadException` (`GameRunner:gamePtr`) when manually copying `Content/` + `Stardew Valley.dll` without the 3 companion PC core DLLs (`StardewValley.GameData.dll`, `xTile.dll`, `BmFont.dll`).
- Bundled 3 open-source MIT NuGet runtime helpers (`System.Data.HashFunction.Interfaces.dll`, `System.Data.HashFunction.xxHash.dll`, `TextCopy.dll` — 0% ConcernedApe files) inside the app bundle.
- Synchronized 4-DLL + `Content/` validation across both the C# `GameHost` and native Mod Garden Setup UI with automatic APFS case normalization and `StardewValley.dll` spacing correction.

---

## [1.1.4] — 2026-11-28

### ✨ Added
- Improved `SDVMobileControls` touch ergonomics, vertical toolbar scroll physics, and multi-slot QuickSave reliability.
- Enhanced `libarchive` Deflate64 fallback for Windows Explorer `.zip` archives and consolidated Cloudflare Bug Report bundles with photo/video attachments.

---

## [1.1.0] — 2026-11-20

### ✨ Added
- **In-App OTA Hot-Patch Engine** with SHA-256 verification and automatic 4-boot crash-loop rollback.
- **Cross-Platform Save Manager** (PC / Android / iOS import, auto-repair, and export) + 20 QuickSave slots.
- **Real-Time Console Log** (`SMAPI-latest.txt`, `engine-latest.log`, `launcher-boot.log`) & **Mod Config Editor**.
- **Online Bug Report** modal with privacy-masked `ErrorLogs.zip` and media attachments.

---

## [1.0.0] — 2026-11-01

### 🎉 Initial Release
- First clean 0%-proprietary **Garden Launcher iOS** build running **Stardew Valley PC 1.6.15** + **SMAPI 4.5.2** on stock iOS with **0% JIT**, native **Mod Garden**, and built-in **SDVMobileControls**.

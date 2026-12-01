# 📥 Installation Guide

[← Back to README](../README.md)

Garden Launcher `v2.0.2` ships **two dedicated official IPAs** tailored to your device's iOS lifecycle — supporting every iPhone and iPad from **iOS / iPadOS 14.0 through 27+** with **0% JIT required**:

| Your iOS / iPadOS Version | Official IPA File | Lifecycle Architecture |
| :--- | :--- | :--- |
| **iOS / iPadOS 14.0 – 15.x** | `Garden-Launcher-2.0.2-iOS14-15.ipa` | Classic `UIApplicationDelegate` (maximum stability on iOS 14–15) |
| **iOS / iPadOS 16.0 – 27+** | `Garden-Launcher-2.0.2-iOS16-27.ipa` | Modern `UIScene` (`SDVSceneDelegate`) + `UIDesignRequiresCompatibility` |

---

## Step 1 — Download & Sideload the Matching IPA

1. Download **`Garden-Launcher-2.0.2-iOS14-15.ipa`** (for iOS 14–15) or **`Garden-Launcher-2.0.2-iOS16-27.ipa`** (for iOS 16–27+) from the [Latest GitHub Release](https://github.com/hanprm9-dot/Garden-Launcher-iOS/releases/latest).
2. Sideload and sign the `.ipa` using any standard iOS signer:
   - **TrollStore** *(permanent signing on supported iOS versions)*
   - **SideStore / AltStore** *(free Apple ID, 7-day auto-refresh)*
   - **Sideloadly** *(Windows / macOS)*
   - **KSign / ESign / Feather** *(enterprise / developer certificate)*
3. If using a free Apple ID or certificate, trust your profile in **Settings → General → VPN & Device Management**.

---

## Step 2 — Import Your Legal PC Stardew Valley `1.6.15` Files

Garden Launcher contains **0% copyrighted game files**. You must provide your own legal copy of **Stardew Valley PC 1.6.15** (Steam or GOG).

### Option A — Import via Archive (Recommended, Fastest)
1. On your PC, compress your Stardew Valley `1.6.15` installation folder into a `.zip`, `.rar`, or `.7z` archive, and transfer it to your iPhone/iPad (AirDrop, iCloud Drive, USB, etc.).
2. Open **Garden Launcher**.
3. On first launch, choose your preferred launcher language (**English** or **Tiếng Việt**).
4. Tap **Import Game Data** and select your archive (or unzipped folder).
5. Wait until all **4 core checkmarks** turn green, then close and reopen the app to launch Stardew Valley!

### Option B — Manual Copy via iOS Files App
If you prefer copying files manually in the Apple **Files** app, place the following inside **`On My iPhone → Garden Launcher → StardewValley/`**:
- `Content/` *(full game Content directory)*
- `Stardew Valley.dll`
- `StardewValley.GameData.dll`
- `xTile.dll`
- `BmFont.dll`

*(All open-source SMAPI 4.5.2 and MIT NuGet runtime helpers are already bundled automatically inside Garden Launcher!)*

---

## Upgrading from an Older Version (`v1.x / v2.0.x` → `v2.0.2`)

- **Install the new `.ipa` directly over the existing app** using the **same Bundle ID** (`com.gardenlauncher.sdvios`).
- **Do NOT delete/uninstall** the old app first!
- All your **Saves, Mods, QuickSave slots, and Settings** remain 100% intact.

# Contributing to Garden Launcher iOS

Thank you for your interest in improving **Garden Launcher iOS**! Whether you're fixing a bug, refining touch controls, adding translations, or improving docs, contributions are welcome.

## Ground Rules

1. **0% Copyrighted Game Assets (Strict)** — Never commit or link copyrighted files from *Stardew Valley* / ConcernedApe LLC (`Stardew Valley.dll`, `Content/*.xnb`, `StardewValley.GameData.dll`, `xTile.dll`, `BmFont.dll`, etc.).
2. **0% Secrets** — Never commit Discord webhooks, Cloudflare API keys, signing certificates (`.p12`, `.mobileprovision`), or local endpoint headers (`sdv_bug_report_local.h`).
3. **0% JIT Safe** — All C# code in `ModGarden/SDVMobileControls/` and runtime patches in `scripts/` must remain 100% compatible with .NET 8 Mono Interpreter on stock iOS (no runtime codegen / `System.Reflection.Emit` / Harmony dynamic detours).
4. **Bilingual Strings** — Any new user-facing string in `ModGarden/*.m` must use `SDVL(@"English text", @"Tiếng Việt")` with English as the primary default.

## Development Workflow

1. Fork the repository and create a feature branch:
   ```bash
   git checkout -b feat/your-feature-name
   ```
2. Keep changes focused and clean:
   - Native UI & launcher logic lives in `ModGarden/*.m`.
   - Mobile controls SMAPI mod lives in `ModGarden/SDVMobileControls/*.cs`.
   - Build & packaging scripts live in `scripts/`.
3. Verify before opening a Pull Request:
   - `dotnet build ModGarden/SDVMobileControls/SDVMobileControls.csproj -c Release` compiles with **0 warnings / 0 errors**.
   - Objective-C code compiles cleanly with `-Wall -Wextra -Wunguarded-availability-new` against iOS 14.0+.
   - No `_exit(0)` calls or hardcoded private URLs/tokens are introduced.
4. Open a Pull Request describing the motivation, behavior changes, and testing steps.

## Need Help?

Join our developer & community channels on [Discord](https://discord.gg/tuTKv9xQ2Z) or open a GitHub Discussion/Issue!

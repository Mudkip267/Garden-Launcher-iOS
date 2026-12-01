# Security Policy

## Supported Versions

Only the latest official release targeting **iOS / iPadOS 14.0 – 27+** receives security updates and bug fixes.

| Version | Supported |
| :--- | :--- |
| `2.0.x` (iOS 14 – 27+) | ✅ Supported |
| `1.x` (Legacy) | ❌ End of Life |

## Security Architecture

- **Archive Extraction Guard**: `ModGarden/Garden.m` validates every archive entry against path traversal (`..`), symbolic links, control characters, entry count limits, and maximum extracted size limits.
- **Hot-Patch Verification**: OTA Hot-Patches require HTTPS transport, strict SHA-256 digest matching prior to extraction, Mach-O/native executable rejection, and path allowlisting.
- **Bug Report Privacy Masking**: `ModGarden/BugReport.m` automatically redacts iOS sandbox application UUIDs (`/Containers/Data/Application/<APP_ID>`) and private LAN IPv4 addresses (`<LAN_IP>`) before packaging `ErrorLogs.zip`.
- **Zero Embedded Game Files**: Official releases contain 0% copyrighted game data and 0% private webhook credentials in source control.

## Reporting a Vulnerability

If you discover a security vulnerability (such as an archive path-traversal bypass, Hot-Patch validation bypass, or Bug Report relay issue):

1. **Do not** open a public GitHub issue with exploit details.
2. Contact the maintainers privately via [GitHub Security Advisories](https://github.com/hanprm9-dot/Garden-Launcher-iOS/security/advisories/new) or open a private Staff ticket on our [Discord server](https://discord.gg/tuTKv9xQ2Z).
3. Include reproduction steps, affected version, and impact assessment. We will acknowledge reports within 48 hours.

# 🤝 Multiplayer & Co-op Guide

[← Back to README](../README.md)

Garden Launcher ships a patched **Lidgren.Network** layer designed for reliable iOS / iPadOS multiplayer over **Wi-Fi LAN**, **Tailscale**, and **ZeroTier** (UDP port `24642`).

---

## Prerequisites

1. **Allow Local Network Access**: When iOS prompts *"Garden Launcher would like to find and connect to devices on your local network"*, tap **Allow** (or enable it in **iOS Settings → Garden Launcher → Local Network**).
2. **Match Your Modlist (`#COOP` Code)**:
   - Open **Mod Garden → Co-op IP**.
   - Compare your **`#COOP-XXXXXX`** fingerprint with your friends (tap **Copy List** to share in Discord/chat).
   - If the codes match, everyone has identical gameplay mods & versions!

---

## Option 1 — Same Wi-Fi / Hotspot (LAN)

1. **Host**: Open **Co-op → Host** in Stardew Valley and start your farm (ensure you have Cabins built!).
2. Open **Mod Garden → Co-op IP** and tap **Copy IP** next to your **`Wi-Fi / LAN`** address (e.g. `192.168.1.42`).
3. **Friends**: Open **Co-op → Join LAN Game**, enter the Host's IP address, and join!

---

## Option 2 — Play Online with Friends (Tailscale / ZeroTier)

Want to play Co-op across different houses or cellular networks?

1. Install **Tailscale** or **ZeroTier One** from the App Store on every player's device (works cross-play with PC Windows/macOS/Linux too!).
2. Join the same virtual VPN network / Tailnet.
3. **Host**: Open **Mod Garden → Co-op IP** and copy the **`VPN / Tailscale / ZeroTier`** IP (`100.x.x.x` or ZeroTier IP).
4. **Friends**: Enter that IP under **Co-op → Join LAN Game**.

> [!TIP]
> Cross-play with **PC Stardew Valley 1.6.15** works out of the box as long as both sides run `1.6.15` and the same SMAPI gameplay mods!

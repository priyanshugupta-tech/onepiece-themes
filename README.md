<div align="center">

# 🏴‍☠️ One Piece Desktop Theme Suite

**Set Sail on Ubuntu GNOME — One Command, Six Legendary Pirate Forms.**

[![Ubuntu 24.04](https://img.shields.io/badge/Ubuntu-24.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)](https://ubuntu.com/)
[![GNOME](https://img.shields.io/badge/DE-GNOME%20Wayland%2FX11-4A86CF?style=for-the-badge&logo=gnome&logoColor=white)](https://www.gnome.org/)
[![Kitty](https://img.shields.io/badge/Terminal-Kitty%20TrueColor-E63946?style=for-the-badge)](https://sw.kovidgoyal.net/kitty/)
[![License: MIT](https://img.shields.io/badge/License-MIT-F4A261?style=for-the-badge)](LICENSE)

*Transform your **2560×1440 wallpaper**, **GTK & icon accents**, **Kitty terminal palette & childhood sticker banner**, and **4 lightweight Conky HUD widgets** in a single command.*

</div>

---

## ⚓ The Grand Line Bounty Board (6 Themes)

| Command ID | Pirate / Technique | GTK & Icon Accent | Shell Backdrop | Bounty |
| :--- | :--- | :--- | :--- | :--- |
| `luffy` | ☠ **Monkey D. Luffy** — *King of the Pirates* | `Yaru-red-dark` / `Yaru-red` | `#241010` Crimson | `฿ 3,000,000,000-` |
| `gear4` | 🌋 **Luffy (Gear 4)** — *Boundman / King Kong Gun* | `Yaru-magenta-dark` / `Yaru-magenta` | `#240D1B` Volcanic Plum | `฿ 1,500,000,000-` |
| `zoro` | ⚔ **Roronoa Zoro** — *King of Hell (Enma)* | `Yaru-viridian-dark` / `Yaru-viridian` | `#0D2418` Emerald | `฿ 1,111,000,000-` |
| `garp` | ✦ **Monkey D. Garp** — *Galaxy Impact* | `Yaru-purple-dark` / `Yaru-purple` | `#15122E` Cosmic Indigo | `฿ 3,000,000,000-` |
| `roger` | 👑 **Gol D. Roger** — *Divine Departure (Kamusari)* | `Yaru-red-dark` / `Yaru-red` | `#260D12` Imperial Burgundy | `฿ 5,564,800,000-` |
| `nami` | 🍊 **Nami & Zeus** — *Thunder Tempo* | `Yaru-dark` / `Yaru` | `#261608` Tangerine Amber | `฿ 366,000,000-` |

---

## 🧭 Ship's Arsenal (Features)

- **⚡ One-Command Haki Switcher (`onepiece-theme`):** Atomically updates your QHD (`2560×1440`) wallpaper, GNOME GTK & icon themes, bottom dock layout, GNOME Terminal + Kitty color palettes, and Conky HUD widgets.
- **🎨 Childhood Sticker Shell Banner (`onepiece-fetch`):** Automatically displays a crisp, transparent die-cut childhood character sticker on Kitty startup alongside live system specs (with a 2×2 quadrant TrueColor fallback in GNOME Terminal).
- **🪟 Dedicated Crew Shells (`onepiece-shell <theme>`):** Spawn a Kitty window permanently locked to any character's colors and childhood banner (e.g. `onepiece-shell zoro`).
- **📊 4 Low-Overhead Conky HUD Widgets** *(managed cleanly via `systemd --user`)*:
  - **Top-Left:** System Monitor (`Uptime`, `CPU`, `RAM`, `Swap`, `Disk`, Top 4 Processes)
  - **Middle-Left:** **☠ WANTED: DEAD OR ALIVE** bounty & rotating crew status card
  - **Bottom-Left:** Personalized greeting, weekday, date & character quote
  - **Top-Right:** Vertical clock, CPU/RAM/Disk bars, live CPU temp, non-blocking cached weather & network speeds

---

## 🚢 Boarding Instructions (Ubuntu 24.04)

### 1. Install Dependencies
```bash
sudo apt update && sudo apt install -y kitty conky-all curl python3-pil
```

### 2. Clone & Install
```bash
git clone https://github.com/priyanshugupta-tech/onepiece-themes.git
cd onepiece-themes
chmod +x install.sh
./install.sh
```

### 3. (Optional) Make Kitty Your Default Terminal
```bash
sudo update-alternatives --set x-terminal-emulator /usr/bin/kitty
```

---

## 🗺️ Navigation & Commands

```bash
# View the crew roster
onepiece-theme list

# Switch themes
onepiece-theme apply luffy
onepiece-theme apply zoro
onepiece-theme apply nami
onepiece-theme apply garp
onepiece-theme apply roger
onepiece-theme apply gear4

# Cycle to the next form or pick randomly
onepiece-theme next
onepiece-theme random

# Enable a GNOME dynamic wallpaper slideshow (every 5 minutes)
onepiece-theme slideshow --duration 300

# Open a dedicated Kitty window locked to a specific character
onepiece-shell garp
```

### ⌨️ Kitty Terminal Shortcuts
| Action | Shortcut |
| :--- | :--- |
| New / Close Tab | `Ctrl+Shift+T` / `Ctrl+Shift+W` |
| Next / Previous Tab | `Ctrl+Shift+Right` / `Ctrl+Shift+Left` |
| Copy / Paste | Highlight to auto-copy, `Ctrl+Shift+C`, `Ctrl+Shift+V` / `Ctrl+V`, or Right-Click |
| Zoom Font In / Out / Reset | `Ctrl++` / `Ctrl+-` / `Ctrl+0` |

> **Pro Tip:** In **GNOME Settings → Keyboard → Custom Shortcuts**, bind `Super+Alt+O` to `~/.local/bin/onepiece-theme next` to switch forms with a single keypress!

---

## 📜 License

Released under the [MIT License](LICENSE).

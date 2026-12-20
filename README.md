<div align="center">

<img src="wallpapers/luffy.jpg" alt="One Piece Desktop Theme Suite" width="100%"/>

# One Piece Desktop Theme Suite

**A unified One Piece theme switcher for Ubuntu 24.04 (GNOME + Kitty + Conky).**

[![Ubuntu 24.04](https://img.shields.io/badge/Ubuntu-24.04%20LTS-E95420?style=flat-square&logo=ubuntu&logoColor=white)](https://ubuntu.com/)
[![GNOME](https://img.shields.io/badge/GNOME-Wayland%2FX11-4A86CF?style=flat-square&logo=gnome&logoColor=white)](https://www.gnome.org/)
[![Kitty](https://img.shields.io/badge/Terminal-Kitty-E63946?style=flat-square)](https://sw.kovidgoyal.net/kitty/)
[![License: MIT](https://img.shields.io/badge/License-MIT-F4A261?style=flat-square)](LICENSE)

Switch your **2560×1440 wallpaper**, **GTK & icon accents**, **Kitty terminal colors & sticker banner**, and **4 Conky desktop widgets** with a single command.

</div>

---

## Themes

| Theme | Wallpaper | Terminal Sticker | Accent & Background |
| :--- | :---: | :---: | :--- |
| **`luffy`**<br>Luffy Theme | <img src="wallpapers/luffy.jpg" width="260"/> | <img src="shell/banners/luffy.png" width="85"/> | `Yaru-red-dark`<br>`#241010` |
| **`gear4`**<br>Gear 4 Theme | <img src="wallpapers/gear4.jpg" width="260"/> | <img src="shell/banners/gear4.png" width="85"/> | `Yaru-magenta-dark`<br>`#240D1B` |
| **`zoro`**<br>Zoro Theme | <img src="wallpapers/zoro.jpg" width="260"/> | <img src="shell/banners/zoro.png" width="85"/> | `Yaru-viridian-dark`<br>`#0D2418` |
| **`garp`**<br>Garp Theme | <img src="wallpapers/garp.jpg" width="260"/> | <img src="shell/banners/garp.png" width="85"/> | `Yaru-purple-dark`<br>`#15122E` |
| **`roger`**<br>Roger Theme | <img src="wallpapers/roger.jpg" width="260"/> | <img src="shell/banners/roger.png" width="85"/> | `Yaru-red-dark`<br>`#260D12` |
| **`nami`**<br>Nami Theme | <img src="wallpapers/nami.jpg" width="260"/> | <img src="shell/banners/nami.png" width="85"/> | `Yaru-dark`<br>`#261608` |

---

## Features

- **Single-Command Switching (`onepiece-theme`)** — Updates your desktop wallpaper, GNOME GTK/icon theme, bottom dock layout, GNOME Terminal + Kitty color palettes, and Conky widgets together.
- **Kitty Sticker Fetch (`onepiece-fetch`)** — Displays a transparent die-cut character sticker on shell startup alongside system specs (with a 2×2 quadrant character-art fallback in GNOME Terminal).
- **Dedicated Terminal Windows (`onepiece-shell <theme>`)** — Launch a Kitty window locked to a specific character's colors and sticker.
- **4 Lightweight Conky Widgets** *(managed via `systemd --user`)*:
  - **Top-Left:** System monitor (Uptime, CPU, RAM, Swap, Disk, Top 4 Processes)
  - **Middle-Left:** Wanted poster & system status card
  - **Bottom-Left:** Greeting, weekday, date, and character quote
  - **Top-Right:** Vertical clock, CPU/RAM/Disk bars, CPU temp, cached weather, and network speed

---

## Installation (Ubuntu 24.04)

1. **Install dependencies:**
   ```bash
   sudo apt update && sudo apt install -y kitty conky-all curl python3-pil
   ```

2. **Clone and run the installer:**
   ```bash
   git clone https://github.com/priyanshugupta-tech/onepiece-themes.git
   cd onepiece-themes
   chmod +x install.sh
   ./install.sh
   ```

3. **(Optional) Set Kitty as your default terminal:**
   ```bash
   sudo update-alternatives --set x-terminal-emulator /usr/bin/kitty
   ```

---

## Usage

```bash
# List all themes
onepiece-theme list

# Apply a theme
onepiece-theme apply luffy
onepiece-theme apply zoro
onepiece-theme apply nami
onepiece-theme apply garp
onepiece-theme apply roger
onepiece-theme apply gear4

# Cycle or pick randomly
onepiece-theme next
onepiece-theme random

# Enable a GNOME wallpaper slideshow (5 min interval)
onepiece-theme slideshow --duration 300

# Open a Kitty window locked to a specific theme
onepiece-shell zoro
```

### Kitty Shortcuts

| Action | Shortcut |
| :--- | :--- |
| New / Close Tab | `Ctrl+Shift+T` / `Ctrl+Shift+W` |
| Next / Previous Tab | `Ctrl+Shift+Right` / `Ctrl+Shift+Left` |
| Copy / Paste | Highlight to auto-copy, `Ctrl+Shift+C`, `Ctrl+Shift+V` / `Ctrl+V`, or Right-Click |
| Zoom Font In / Out / Reset | `Ctrl++` / `Ctrl+-` / `Ctrl+0` |

> **Tip:** In **GNOME Settings → Keyboard → Custom Shortcuts**, bind `Super+Alt+O` to `~/.local/bin/onepiece-theme next` to switch themes with a single keypress.

---

## License

MIT License — see [LICENSE](LICENSE).

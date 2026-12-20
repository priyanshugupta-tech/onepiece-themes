# One Piece Desktop Theme Suite (Ubuntu GNOME + Kitty + Conky)

A complete, one-command **One Piece desktop customization suite** for **Ubuntu 24.04 (GNOME / Wayland & X11)**.  
Switch your **2560×1440 wallpaper**, **GTK & icon accents**, **Kitty terminal palette & childhood sticker banner**, and **4 lightweight Conky desktop widgets** together with a single command.

## Themes Included

| Theme ID | Character & Vibe | GTK / Icon Accent | Shell Background | Bounty |
| :--- | :--- | :--- | :--- | :--- |
| `luffy` | **Luffy** — King of the Pirates | `Yaru-red-dark` / `Yaru-red` | `#241010` Crimson | `฿ 3,000,000,000-` |
| `gear4` | **Luffy (Gear 4)** — Boundman | `Yaru-magenta-dark` / `Yaru-magenta` | `#240D1B` Volcanic Plum | `฿ 1,500,000,000-` |
| `zoro` | **Roronoa Zoro** — King of Hell | `Yaru-viridian-dark` / `Yaru-viridian` | `#0D2418` Emerald | `฿ 1,111,000,000-` |
| `garp` | **Monkey D. Garp** — Galaxy Impact | `Yaru-purple-dark` / `Yaru-purple` | `#15122E` Cosmic Indigo | `฿ 3,000,000,000-` |
| `roger` | **Gol D. Roger** — Divine Departure | `Yaru-red-dark` / `Yaru-red` | `#260D12` Imperial Burgundy | `฿ 5,564,800,000-` |
| `nami` | **Nami & Zeus** — Thunder Tempo | `Yaru-dark` / `Yaru` | `#261608` Tangerine Amber | `฿ 366,000,000-` |

---

## Features

- **Unified Theme CLI (`onepiece-theme`)** — Atomically switches wallpaper, GTK/icon theme, GNOME Dock bottom layout, GNOME Terminal + Kitty colors, and Conky widgets.
- **Kitty Terminal Fetch & Childhood Stickers (`onepiece-fetch`)** — Automatically renders a crisp, transparent die-cut childhood character sticker on shell startup alongside system specs, with 2×2 quadrant character-art fallback in GNOME Terminal.
- **Dedicated Character Shells (`onepiece-shell <theme>`)** — Open a Kitty window permanently locked to any character's colors and banner.
- **4 Low-Overhead Conky Widgets:**
  - **Top-Left:** System monitor (Uptime, CPU, RAM, Swap, Disk, Top 4 Processes)
  - **Middle-Left:** Funny **WANTED: DEAD OR ALIVE** bounty & rotating crew status card
  - **Bottom-Left:** Personalized greeting, weekday, date & character quote
  - **Top-Right:** Vertical clock, CPU/RAM/Disk bars, CPU temperature, non-blocking cached weather, and network speed

---

## Installation (Ubuntu 24.04)

1. **Install dependencies:**
   ```bash
   sudo apt update && sudo apt install -y kitty conky-all curl python3-pil
   ```

2. **Clone & run the installer:**
   ```bash
   git clone https://github.com/<your-username>/one-piece-desktop.git
   cd one-piece-desktop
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
# List all 6 themes
onepiece-theme list

# Switch themes
onepiece-theme apply luffy
onepiece-theme apply zoro
onepiece-theme apply nami
onepiece-theme apply garp
onepiece-theme apply roger
onepiece-theme apply gear4

# Cycle or pick randomly
onepiece-theme next
onepiece-theme random

# Enable dynamic GNOME wallpaper slideshow (5 min interval)
onepiece-theme slideshow --duration 300

# Open a dedicated Kitty window locked to a specific character
onepiece-shell zoro
```

### Kitty Shortcuts
- **New / Close Tab:** `Ctrl+Shift+T` / `Ctrl+Shift+W`
- **Switch Tabs:** `Ctrl+Shift+Left` / `Ctrl+Shift+Right`
- **Copy / Paste:** Highlight to auto-copy, `Ctrl+Shift+C`, `Ctrl+Shift+V` / `Ctrl+V`, or right-click
- **Font Zoom:** `Ctrl++` / `Ctrl+-` / `Ctrl+0`

### Keyboard Shortcut for Instant Theme Switching
In **GNOME Settings → Keyboard → Custom Shortcuts**, bind `Super+Alt+O` to:
```bash
~/.local/bin/onepiece-theme next
```

---

## License

MIT License — see [LICENSE](LICENSE).

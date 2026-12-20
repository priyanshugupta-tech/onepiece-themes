# One Piece Desktop Theme Suite (Ubuntu GNOME)

A modular theme-switching repository for **Ubuntu 24.04 (GNOME / Wayland)** featuring 6 iconic One Piece combat styles:

| Theme ID | Character & Technique | GTK Accent | Terminal Vibe |
| :--- | :--- | :--- | :--- |
| `gear5` | **Luffy** — Gear 5 (Sun God Nika) | `Yaru-purple-dark` | Cosmic indigo, dawn gold & lavender |
| `gear4` | **Luffy** — Gear 4 (Armament Haki) | `Yaru-red-dark` | Obsidian black, crimson & steam gray |
| `king-of-hell` | **Zoro** — King of Hell (Enma) | `Yaru-viridian-dark` | Abyssal green-black, emerald & violet |
| `galaxy-impact` | **Garp** — Galaxy Impact | `Yaru-purple-dark` | Deep space navy, shockwave magenta & gold |
| `divine-departure` | **Shanks & Roger** — Divine Departure (*Kamusari*) | `Yaru-red-dark` | Imperial crimson, Conqueror's scarlet & gold |
| `thunder-tempo` | **Nami & Zeus** — Thunder Tempo | `Yaru-blue-dark` | Stormy slate, lightning cyan & Zeus yellow |

---

## How It Works

1. **Theme Profiles (`themes/*.json`)** — Each JSON file defines the GTK theme, icon theme, color-scheme, terminal 16-color palette, prompt symbol, and wallpaper stem.
2. **Theme Switcher CLI (`bin/onepiece-theme`)** — Uses `gsettings` to atomically update:
   - Desktop wallpaper (`org.gnome.desktop.background`)
   - GTK & Icon theme (`org.gnome.desktop.interface`)
   - Default GNOME Terminal profile colors (`org.gnome.Terminal.Legacy.Profile`)
   - Active shell state (`~/.config/onepiece-theme/current.sh`)
3. **Shell Prompt & Fetch (`shell/onepiece-prompt.sh`)** — Adds a themed Bash prompt badge (`[☀ gear5]`) and `onepiece-fetch` ASCII Straw Hat banner.
4. **Wallpapers (`wallpapers/`)** — Ships with crisp 1920×1080 SVG starter wallpapers. Drop your own `.jpg`, `.png`, or `.webp` with the same stem (e.g. `wallpapers/gear5.jpg`) and `onepiece-theme` will automatically prioritize it over the `.svg`.

---

## Quickstart

```bash
cd /home/priyanshu/.gemini/antigravity/scratch/one-piece-desktop
chmod +x install.sh
./install.sh
```

Then try:

```bash
# List all 6 themes
onepiece-theme list

# Apply a specific theme
onepiece-theme apply gear5
onepiece-theme apply king-of-hell
onepiece-theme apply divine-departure

# Cycle to the next theme or pick randomly
onepiece-theme next
onepiece-theme random

# Enable automatic GNOME wallpaper slideshow across all 6 themes (every 5 min)
onepiece-theme slideshow --duration 300

# Show themed ASCII Straw Hat banner in terminal
source ~/.bashrc
onepiece-fetch
```

---

## Optional: Level Up Your GNOME Desktop

To make the One Piece desktop look even cleaner on Ubuntu 24.04:

1. **Install GNOME Extension Manager:**
   ```bash
   sudo apt update && sudo apt install -y gnome-shell-extension-manager gnome-tweaks
   ```
2. **Recommended Extensions** (install via Extension Manager):
   - **Blur my Shell** — Adds translucent blur to the top bar, overview, and app grid so your Gear 5 / Galaxy Impact wallpaper shines through.
   - **Just Perfection** — Trim top-bar clutter for a cleaner anime rice.
   - **Shortcut Binding** — In **Settings → Keyboard → Custom Shortcuts**, bind `Super+Alt+O` to `~/.local/bin/onepiece-theme next` so you can switch Haki forms with a single keypress!

#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
BASHRC="$HOME/.bashrc"
SOURCE_LINE="source \"$REPO_DIR/shell/onepiece-prompt.sh\""

chmod +x "$REPO_DIR/bin/onepiece-theme"
chmod +x "$REPO_DIR/scripts/generate_starter_wallpapers.py"
chmod +x "$REPO_DIR/scripts/start-conky.sh"
chmod +x "$REPO_DIR/scripts/run-conky-session.sh"

mkdir -p "$LOCAL_BIN"
ln -sf "$REPO_DIR/bin/onepiece-theme" "$LOCAL_BIN/onepiece-theme"
echo "Linked $LOCAL_BIN/onepiece-theme -> $REPO_DIR/bin/onepiece-theme"

if ! grep -Fq "$REPO_DIR/shell/onepiece-prompt.sh" "$BASHRC" 2>/dev/null; then
    {
        SYSTEMD_USER_DIR="$HOME/.config/systemd/user"
mkdir -p "$SYSTEMD_USER_DIR"
cat > "$SYSTEMD_USER_DIR/onepiece-conky.service" << EOF
[Unit]
Description=One Piece Conky Desktop Widgets
After=graphical-session.target

[Service]
Type=simple
ExecStart=$REPO_DIR/scripts/run-conky-session.sh
Restart=on-failure
RestartSec=3

[Install]
WantedBy=graphical-session.target
EOF
systemctl --user daemon-reload >/dev/null 2>&1 || true
systemctl --user enable onepiece-conky.service >/dev/null 2>&1 || true
echo "Configured systemd user service in $SYSTEMD_USER_DIR/onepiece-conky.service"
        echo "# One Piece Desktop Theme Prompt & Fetch"
        echo "$SOURCE_LINE"
    } >> "$BASHRC"
    echo "Added One Piece prompt to $BASHRC"
else
    echo "One Piece prompt already configured in $BASHRC"
fi

KITTY_CONF="$HOME/.config/kitty/kitty.conf"
KITTY_INCLUDE="include $REPO_DIR/shell/kitty-onepiece.conf"
mkdir -p "$HOME/.config/kitty"
if ! grep -Fq "$REPO_DIR/shell/kitty-onepiece.conf" "$KITTY_CONF" 2>/dev/null; then
    {
        echo "# One Piece Kitty Theme"
        echo "$KITTY_INCLUDE"
    } >> "$KITTY_CONF"
    echo "Configured Kitty in $KITTY_CONF"
fi

SYSTEMD_USER_DIR="$HOME/.config/systemd/user"
mkdir -p "$SYSTEMD_USER_DIR"
cat > "$SYSTEMD_USER_DIR/onepiece-conky.service" << EOF
[Unit]
Description=One Piece Conky Desktop Widgets
After=graphical-session.target

[Service]
Type=simple
ExecStart=$REPO_DIR/scripts/run-conky-session.sh
Restart=on-failure
RestartSec=3

[Install]
WantedBy=graphical-session.target
EOF
systemctl --user daemon-reload >/dev/null 2>&1 || true
systemctl --user enable onepiece-conky.service >/dev/null 2>&1 || true
echo "Configured systemd user service in $SYSTEMD_USER_DIR/onepiece-conky.service"
echo "Done! Try running:"
echo "  ~/.local/bin/onepiece-theme list"
echo "  ~/.local/bin/onepiece-theme apply luffy"
echo "  source ~/.bashrc && onepiece-fetch"

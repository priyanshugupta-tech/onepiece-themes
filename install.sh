#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
BASHRC="$HOME/.bashrc"
SOURCE_LINE="source \"$REPO_DIR/shell/onepiece-prompt.sh\""

chmod +x "$REPO_DIR/bin/onepiece-theme"
chmod +x "$REPO_DIR/scripts/generate_starter_wallpapers.py"

mkdir -p "$LOCAL_BIN"
ln -sf "$REPO_DIR/bin/onepiece-theme" "$LOCAL_BIN/onepiece-theme"
echo "Linked $LOCAL_BIN/onepiece-theme -> $REPO_DIR/bin/onepiece-theme"

if ! grep -Fq "$REPO_DIR/shell/onepiece-prompt.sh" "$BASHRC" 2>/dev/null; then
    {
        echo ""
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

echo ""
echo "Done! Try running:"
echo "  ~/.local/bin/onepiece-theme list"
echo "  ~/.local/bin/onepiece-theme apply luffy"
echo "  source ~/.bashrc && onepiece-fetch"

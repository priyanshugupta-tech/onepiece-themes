#!/usr/bin/env bash
# Launch all One Piece Conky desktop widgets via systemd --user (or setsid fallback)
set -euo pipefail

if ! command -v conky >/dev/null 2>&1; then
    exit 0
fi

CONKY_DIR="$HOME/.config/conky/onepiece"
if [[ ! -d "$CONKY_DIR" ]]; then
    exit 0
fi

if systemctl --user list-unit-files onepiece-conky.service >/dev/null 2>&1; then
    systemctl --user restart onepiece-conky.service
    exit 0
fi

export DISPLAY="${DISPLAY:-:0}"
if [[ -z "${XAUTHORITY:-}" ]]; then
    XAUTH_FILE=$(ls "/run/user/$(id -u)"/.mutter-Xwaylandauth.* 2>/dev/null | head -n1 || true)
    if [[ -n "$XAUTH_FILE" ]]; then
        export XAUTHORITY="$XAUTH_FILE"
    elif [[ -f "$HOME/.Xauthority" ]]; then
        export XAUTHORITY="$HOME/.Xauthority"
    fi
fi

pkill -x conky >/dev/null 2>&1 || true
sleep 0.4

for cfg in sysinfo.conf wanted-bounty.conf greeting.conf clock-stats.conf; do
    if [[ -f "$CONKY_DIR/$cfg" ]]; then
        setsid -f conky -c "$CONKY_DIR/$cfg" >/dev/null 2>&1 </dev/null
    fi
done

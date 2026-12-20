#!/usr/bin/env bash
# Launch all One Piece Conky desktop widgets (top-left sysinfo, bottom-left greeting, top-right clock+weather)
set -euo pipefail

if ! command -v conky >/dev/null 2>&1; then
    exit 0
fi

CONKY_DIR="$HOME/.config/conky/onepiece"
if [[ ! -d "$CONKY_DIR" ]]; then
    exit 0
fi

pkill -x conky >/dev/null 2>&1 || true
sleep 0.3

conky -d -c "$CONKY_DIR/sysinfo.conf" >/dev/null 2>&1
conky -d -c "$CONKY_DIR/greeting.conf" >/dev/null 2>&1
conky -d -c "$CONKY_DIR/clock-stats.conf" >/dev/null 2>&1

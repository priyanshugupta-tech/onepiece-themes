#!/usr/bin/env bash
# Foreground supervisor for systemd --user onepiece-conky.service
set -euo pipefail

CONKY_DIR="$HOME/.config/conky/onepiece"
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
sleep 0.3

pids=()
for cfg in sysinfo.conf wanted-bounty.conf greeting.conf clock-stats.conf; do
    if [[ -f "$CONKY_DIR/$cfg" ]]; then
        conky -c "$CONKY_DIR/$cfg" &
        pids+=($!)
    fi
done

trap 'kill "${pids[@]}" 2>/dev/null || true; exit 0' INT TERM
wait

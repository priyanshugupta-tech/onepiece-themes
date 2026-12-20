#!/usr/bin/env bash
# Non-blocking cached weather reader for Conky (never stalls Conky startup)
CACHE_FILE="$HOME/.cache/onepiece-weather.txt"
mkdir -p "$HOME/.cache"

if [[ -f "$CACHE_FILE" ]]; then
    cat "$CACHE_FILE"
else
    echo "Checking weather..."
fi

# Refresh in background if missing or older than 30 minutes
if [[ ! -f "$CACHE_FILE" ]] || [[ -n "$(find "$CACHE_FILE" -mmin +30 2>/dev/null)" ]]; then
    (
        out=$(curl -s --max-time 3 "wttr.in/?format=%t+(%C)\nHumidity:+%h" 2>/dev/null || true)
        if [[ -n "$out" ]] && [[ "$out" != *"Unknown"* ]] && [[ "$out" != *"<html"* ]]; then
            printf "%s\n" "$out" > "${CACHE_FILE}.tmp" && mv "${CACHE_FILE}.tmp" "$CACHE_FILE"
        elif [[ ! -f "$CACHE_FILE" ]]; then
            echo "Offline" > "$CACHE_FILE"
        fi
    ) >/dev/null 2>&1 &
fi

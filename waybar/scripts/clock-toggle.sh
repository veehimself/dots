#!/usr/bin/env bash
# ~/.config/waybar/scripts/clock-toggle.sh
# Flips the clock between time and date mode, then pokes waybar
# via SIGRTMIN+8 so the update is instant instead of waiting for interval=1.

STATE_FILE=/tmp/waybar_clock_mode
mode=$(cat "$STATE_FILE" 2>/dev/null || echo "time")

if [ "$mode" = "time" ]; then
    echo "date" > "$STATE_FILE"
else
    echo "time" > "$STATE_FILE"
fi

# Signal waybar — the custom/clock module listens on signal 8 (= SIGRTMIN+8)
pkill -SIGRTMIN+8 waybar

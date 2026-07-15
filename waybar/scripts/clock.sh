#!/usr/bin/env bash
# ~/.config/waybar/scripts/clock.sh
# Outputs either HH:MM or "Day DD Mon" depending on the toggle state.
# Called every second by waybar; also re-triggered instantly on SIGRTMIN+8.

STATE_FILE=/tmp/waybar_clock_mode
mode=$(cat "$STATE_FILE" 2>/dev/null || echo "time")

if [ "$mode" = "time" ]; then
    date "+%H:%M"
else
    date "+%a %d %b"
fi

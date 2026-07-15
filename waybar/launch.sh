#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  ~/.config/waybar/launch.sh                                  ║
# ║  Pre-flight launcher — waits for AK820 battery cache before  ║
# ║  starting waybar so the percentage shows on first render.    ║
# ╚══════════════════════════════════════════════════════════════╝
#
# Replace your waybar exec line in hyprland.conf with:
#   exec-once = ~/.config/waybar/launch.sh

set -euo pipefail

CACHE=/tmp/ak820_battery_cache
LISTEN=/usr/local/bin/ak820_listen.sh

# How long (in 0.25 s ticks) to wait for the cache before giving up.
# 20 ticks = 5 seconds — long enough for the dongle to enumerate on boot,
# short enough that waybar isn't visibly delayed if the keyboard is off.
MAX_TICKS=20

# ── 1. Kill any stale waybar instance (e.g. on a config reload) ──────────────
pkill -x waybar 2>/dev/null || true

# ── 2. Check whether the dongle/keyboard is likely connected ─────────────────
# ak820_listen.sh talks to a hidraw node — if no hidraw device exists that
# matches, the script exits immediately and the cache stays empty.
# We detect this cheaply by checking /sys/class/hidraw before spawning anything.
dongle_present=false
if ls /sys/class/hidraw/ &>/dev/null && [ -n "$(ls /sys/class/hidraw/)" ]; then
    dongle_present=true
fi

# ── 3. Start the listener if the dongle looks present ────────────────────────
if "$dongle_present" && [ -x "$LISTEN" ]; then
    # Only spawn a new listener if one isn't already running
    if ! pgrep -f ak820_listen.sh &>/dev/null; then
        # Pipe output straight to cache so waybar's ak820_battery.sh finds it
        bash "$LISTEN" > "$CACHE" 2>/dev/null &
        listener_pid=$!
    fi
fi

# ── 4. Wait for the cache to be populated (non-empty file) ───────────────────
if "$dongle_present"; then
    ticks=0
    while [ $ticks -lt $MAX_TICKS ]; do
        if [ -s "$CACHE" ]; then
            echo "[waybar/launch] AK820 cache ready: $(cat "$CACHE")%"
            break
        fi
        sleep 0.25
        ticks=$((ticks + 1))
    done

    if [ $ticks -ge $MAX_TICKS ]; then
        # Timed out — keyboard may be off or dongle not responding.
        # Clear stale cache so the module shows "--" rather than a stale value.
        echo "[waybar/launch] AK820 cache timeout — keyboard off or not responding"
        rm -f "$CACHE"
    fi
else
    echo "[waybar/launch] No hidraw devices found — skipping AK820 wait"
    rm -f "$CACHE"   # clear any stale cache from a previous session
fi

# ── 5. Launch waybar ─────────────────────────────────────────────────────────
exec waybar

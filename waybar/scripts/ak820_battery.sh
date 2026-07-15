#!/usr/bin/env bash
# ~/.config/waybar/scripts/ak820_battery.sh
# Reads the battery level from /tmp/ak820_battery_cache, which your existing
# /usr/local/bin/ak820_listen.sh writes to.  Outputs waybar's return-type=json
# format so the "class" field can drive CSS state styling.

CACHE="/tmp/ak820_battery_cache"
LISTENER="/usr/local/bin/ak820_listen.sh"

if [ ! -f "$CACHE" ]; then
    # Check if the listener is already running to avoid spawning duplicate processes
    if ! pgrep -f "$LISTENER" > /dev/null; then
        # Run in the background and detach completely from Waybar
        nohup "$LISTENER" >/dev/null 2>&1 &
    fi

    # Output the required Waybar JSON and exit while the listener works in the background
    echo '{"text":"--","tooltip":"AK820: cache not found (is ak820_listen.sh running?)","class":"unknown"}'
    exit 0
fi

LEVEL=$(tr -d '[:space:]' < "$CACHE" | cut -d',' -f1 | cut -d'.' -f1)

if [ -z "$LEVEL" ]; then
    echo '{"text":"--","tooltip":"AK820: empty cache","class":"unknown"}'
    exit 0
fi

# Drive colour class from level so CSS can style low/critical differently
if   [ "$LEVEL" -le 10 ] 2>/dev/null; then CLASS="critical"
elif [ "$LEVEL" -le 25 ] 2>/dev/null; then CLASS="warning"
else                                       CLASS="ok"
fi

echo "{\"text\":\"${LEVEL}%\",\"tooltip\":\"AK820 Keyboard: ${LEVEL}%\",\"class\":\"${CLASS}\"}"

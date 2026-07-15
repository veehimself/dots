#!/usr/bin/env bash
# network-menu.sh — wofi network manager (nmcli-based)

WOFI_STYLE="$HOME/.config/wofi/style.css"

# --hide-search belongs on WOFI_MENU and WOFI_LIST only — never WOFI_BASE.
# Putting it in WOFI_BASE means the password prompt inherits it, the input
# field is hidden, nothing shows when you type, PASS stays empty, no connect.
WOFI_BASE=(--dmenu --style="$WOFI_STYLE" --width=500)
WOFI_MENU=(--lines=5 --hide-search --class=network-menu)
WOFI_LIST=(--lines=8 --hide-search --class=network-menu)
WOFI_PASS=(--password --lines=1 --width=460 --class=network-pass)

notify() { notify-send -a "Network" "$1" "$2" -i network-wireless; }

# Outputs records separated by \x1f (ASCII unit separator) — safe against
# colons, pipes, spaces, and tabs that appear in SSIDs or security strings.
# Format:  SSID \x1f SECURITY \x1f DISPLAY_LINE
get_wifi_list() {
    nmcli -t -f SSID,SIGNAL,SECURITY,IN-USE device wifi list 2>/dev/null | \
    while IFS=: read -r ssid signal security inuse; do
        [ -z "$ssid" ] && continue
        ssid="${ssid//\\:/:}"
        [ "$inuse" = "*" ] && active="󰤨 " || active=""
        if   [ "$signal" -ge 80 ] 2>/dev/null; then sig="󰤨"
        elif [ "$signal" -ge 60 ] 2>/dev/null; then sig="󰤥"
        elif [ "$signal" -ge 40 ] 2>/dev/null; then sig="󰤢"
        else sig="󰤟"; fi
        [ "$security" != "--" ] && lock="󰌾 " || lock=""
        printf '%s\x1f%s\x1f%s%s  %s  %s%s%%\n' \
            "$ssid" "$security" "$active" "$sig" "$ssid" "$lock" "$signal"
    done | awk -F'\x1f' '!seen[$1]++'
}

# ── Main menu (5 items → --lines=5, no empty gap) ────────────────────────────
MENU=$(printf "󰤨  Scan / Connect WiFi\n󰲛  Manage Connections\n󰖩  Toggle WiFi\n󰈀  Ethernet Status\n󰅛  Disconnect All" | \
    wofi "${WOFI_BASE[@]}" "${WOFI_MENU[@]}")
[ -z "$MENU" ] && exit 0

case "$MENU" in

    *"Scan / Connect WiFi"*)
        notify "Scanning" "Scanning for networks…"
        nmcli device wifi rescan 2>/dev/null
        sleep 2

        WIFI_DATA=$(get_wifi_list)
        [ -z "$WIFI_DATA" ] && notify "Error" "No networks found" && exit 1

        DISPLAY_LIST=$(echo "$WIFI_DATA" | cut -d$'\x1f' -f3)

        SELECTED=$(echo "$DISPLAY_LIST" | \
            wofi "${WOFI_BASE[@]}" "${WOFI_LIST[@]}" --prompt="Select Network")
        [ -z "$SELECTED" ] && exit 0

        MATCHED=$(echo "$WIFI_DATA" | awk -F$'\x1f' -v sel="$SELECTED" '$3 == sel { print; exit }')
        SSID=$(echo "$MATCHED"     | cut -d$'\x1f' -f1)
        SECURITY=$(echo "$MATCHED" | cut -d$'\x1f' -f2)

        [ -z "$SSID" ] && notify "Error" "Could not parse network name" && exit 1

        # Saved profile → bring it up directly, no agent, no GTK popup.
        if nmcli connection show "$SSID" &>/dev/null; then
            if nmcli -w 15 connection up "$SSID"; then
                notify "Connected" "Connected to $SSID"
            else
                notify "Failed" "Could not connect to $SSID"
            fi
            exit $?
        fi

        # Open network → direct connect, no password needed.
        if [ "$SECURITY" = "--" ]; then
            if nmcli -w 15 device wifi connect "$SSID" 2>/dev/null; then
                notify "Connected" "Connected to $SSID"
            else
                notify "Failed" "Could not connect to $SSID"
                exit 1
            fi
            exit 0
        fi

        # New secured network — wofi password prompt.
        # Use < /dev/null (not printf '' |): piping can send EOF before wofi
        # renders and it exits immediately with nothing captured.
        # No --hide-search here (WOFI_PASS doesn't have it) — the input
        # field must be visible so the user can see what they're typing.
        PASS=$(wofi "${WOFI_BASE[@]}" "${WOFI_PASS[@]}" \
            --prompt="󰌾  $SSID" < /dev/null)
        [ -z "$PASS" ] && exit 0

        ERR=$(nmcli -w 15 device wifi connect "$SSID" password "$PASS" 2>&1)
        if [ $? -eq 0 ]; then
            notify "Connected" "Connected to $SSID"
        else
            notify "Failed" "${ERR%%$'\n'*}"
            exit 1
        fi
        ;;

    *"Manage Connections"*)
        nm-connection-editor &
        ;;

    *"Toggle WiFi"*)
        STATE=$(nmcli radio wifi)
        if [ "$STATE" = "enabled" ]; then
            nmcli radio wifi off && notify "WiFi" "WiFi disabled"
        else
            nmcli radio wifi on  && notify "WiFi" "WiFi enabled"
        fi
        ;;

    *"Ethernet Status"*)
        ETH=$(nmcli -t -f DEVICE,STATE,CONNECTION device | grep ethernet)
        if [ -z "$ETH" ]; then
            notify "Ethernet" "No ethernet device detected"
        else
            notify "Ethernet" "$ETH"
        fi
        ;;

    *"Disconnect All"*)
        DEVICES=$(nmcli -t -f DEVICE,TYPE,STATE device | grep ":connected" | cut -d: -f1)
        if [ -z "$DEVICES" ]; then
            notify "Network" "No active connections"
        else
            # shellcheck disable=SC2086
            nmcli device disconnect $DEVICES
            notify "Network" "All connections disconnected"
        fi
        ;;
esac

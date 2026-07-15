#!/usr/bin/env bash
# dns-switcher.sh — Switch DNS servers (fixes Discord on BSNL ISP)
# Requires: nmcli, notify-send

WOFI_ARGS="--dmenu --hide-search --style=$HOME/.config/wofi/style.css --width=500 --height=380 --prompt=DNS"

notify() { notify-send -a "DNS Switcher" "$1" "$2" -i preferences-system-network; }

# DNS profiles — add/remove as needed
declare -A DNS_NAMES=(
    ["Cloudflare"]="1.1.1.1,1.0.0.1"
    ["Google"]="8.8.8.8,8.8.4.4"
    ["Quad9"]="9.9.9.9,149.112.112.112"
    ["AdGuard"]="94.140.14.14,94.140.15.15"
    ["OpenDNS"]="208.67.222.222,208.67.220.220"
    ["Cloudflare DoH"]="1.1.1.1,1.0.0.1"
    ["NextDNS"]="45.90.28.0,45.90.30.0"
    ["BSNL Default (auto)"]="auto"
)

# Get active connection
ACTIVE_CON=$(nmcli -t -f NAME,DEVICE,TYPE connection show --active | grep -v loopback | head -1 | cut -d: -f1)

if [ -z "$ACTIVE_CON" ]; then
    notify "Error" "No active network connection found"
    exit 1
fi

# Get current DNS
CURRENT_DNS=$(nmcli connection show "$ACTIVE_CON" | grep "ipv4.dns:" | awk '{print $2}')
[ -z "$CURRENT_DNS" ] && CURRENT_DNS="auto (ISP)"

# Build menu
MENU_ITEMS=""
for name in "Cloudflare" "Google" "Quad9" "AdGuard" "OpenDNS" "NextDNS" "BSNL Default (auto)"; do
    SERVERS="${DNS_NAMES[$name]}"
    if [ "$name" = "BSNL Default (auto)" ]; then
        MENU_ITEMS+="󰖟  $name  (revert to ISP DNS)\n"
    else
        IFS=',' read -r p s <<< "$SERVERS"
        MENU_ITEMS+="󰯉  $name  ($p)\n"
    fi
done
MENU_ITEMS+="󰿟  Custom DNS..."
MENU_ITEMS+="\n  Show Current DNS"

SELECTED=$(printf "%b" "$MENU_ITEMS" | wofi $WOFI_ARGS)

apply_dns() {
    local name="$1"
    local dns="$2"
    if [ "$dns" = "auto" ]; then
        nmcli connection modify "$ACTIVE_CON" ipv4.dns "" ipv4.ignore-auto-dns no
        notify "DNS Reset" "Reverted to ISP DNS on '$ACTIVE_CON'"
    else
        IFS=',' read -r primary secondary <<< "$dns"
        nmcli connection modify "$ACTIVE_CON" \
            ipv4.dns "$primary $secondary" \
            ipv4.ignore-auto-dns yes
        notify "DNS Changed" "$name: $primary / $secondary\nActive on: $ACTIVE_CON"
    fi
    nmcli connection up "$ACTIVE_CON" &>/dev/null
}

case "$SELECTED" in
    *"Cloudflare"*)   apply_dns "Cloudflare" "${DNS_NAMES[Cloudflare]}" ;;
    *"Google"*)       apply_dns "Google" "${DNS_NAMES[Google]}" ;;
    *"Quad9"*)        apply_dns "Quad9" "${DNS_NAMES[Quad9]}" ;;
    *"AdGuard"*)      apply_dns "AdGuard" "${DNS_NAMES[AdGuard]}" ;;
    *"OpenDNS"*)      apply_dns "OpenDNS" "${DNS_NAMES[OpenDNS]}" ;;
    *"NextDNS"*)      apply_dns "NextDNS" "${DNS_NAMES[NextDNS]}" ;;
    *"BSNL Default"*) apply_dns "BSNL Default" "auto" ;;
    *"Custom DNS"*)
        CUSTOM=$(echo "" | wofi --dmenu --style=$HOME/.config/wofi/style.css \
            --width=400 --height=100 --prompt="Enter DNS (e.g. 1.1.1.1,8.8.8.8)")
        if [ -n "$CUSTOM" ]; then
            apply_dns "Custom" "$CUSTOM"
        fi
        ;;
    *"Show Current DNS"*)
        notify "Current DNS" "Connection: $ACTIVE_CON\nDNS: $CURRENT_DNS"
        ;;
esac

#!/usr/bin/env bash
# power-menu.sh — Power menu via wofi (Catppuccin Mocha)

WOFI_ARGS="--dmenu --style=$HOME/.config/hypr/scripts/power-menu.css --width=260 --lines=5 --prompt=Power --hide-search --no-actions"

SELECTED=$(printf "󰐥  Shutdown\n󰜉  Reboot\n󰍃  Logout\n󰒲  Sleep\n󰌾  Lock" | wofi $WOFI_ARGS)

case "$SELECTED" in
    *"Shutdown"*) systemctl poweroff ;;
    *"Reboot"*)   systemctl reboot ;;
    *"Logout"*)   hyprctl dispatch exit ;;
    *"Sleep"*)    systemctl suspend ;;
    *"Lock"*)     hyprlock ;;
esac

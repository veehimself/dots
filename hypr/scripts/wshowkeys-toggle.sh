#!/usr/bin/env bash

if pgrep -f showmethekey-gtk > /dev/null; then
    pkill -f showmethekey-gtk
    notify-send -a "Keys" "Key display OFF" -i input-keyboard -t 1500
else
    showmethekey-gtk --no-app-win --keys-win --no-clickable &
    notify-send -a "Keys" "Key display ON" -i input-keyboard -t 1500
fi

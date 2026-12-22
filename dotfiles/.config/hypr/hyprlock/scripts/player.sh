#!/usr/bin/env bash

status=$(playerctl status)

case "$status" in
    "Playing")
        icon=""
        ;;
    "Paused")
        icon=""
        ;;
    *)
        exit 0
        ;;
esac

playerctl metadata --format "<span alpha='90%'><span foreground='#d1524d'>$icon</span> {{ trunc(title, 56) }}</span>"


#!/usr/bin/env bash

MAX_LENGTH=57

status=$(playerctl status)

case "$status" in
    "Playing")
        icon=""
        ;;
    "Paused")
        icon=""
        ;;
    "Stopped")
        icon=""
        ;;
    *)
        exit 0
        ;;
esac

title="$(playerctl metadata --format "{{ markup_escape(title) }}")"

if [[ -z "$title" ]]; then
    exit 0
fi

if (( ${#title} > MAX_LENGTH )); then
    title="${title:0:MAX_LENGTH-1}…"
fi

echo "<span alpha='90%'><span foreground='#d1524d'>$icon</span> $title</span>"


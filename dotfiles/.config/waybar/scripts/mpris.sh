#!/usr/bin/env bash

playerctl metadata --format '{"status": "{{status}}", "title": "{{markup_escape(title)}}", "artist": "{{markup_escape(artist)}}", "album": "{{markup_escape(album)}}"}' -F |
while IFS= read -r line; do
    status=$(jq -r '.status' <<< "$line")
    title=$(jq -r '.title' <<< "$line")
    artist=$(jq -r '.artist' <<< "$line")
    album=$(jq -r '.album' <<< "$line")

    if [[ -n "$artist" || -n "$album" ]]; then
        if [[ -n "$artist" && -n "$album" ]]; then
            separator=" - "
        else
            separator=""
        fi

        tooltip="\"tooltip\": \"$artist$separator$album\","
    else
        tooltip=""
    fi

    echo "{\"text\": \"$title\", $tooltip \"alt\": \"$status\"}"
done


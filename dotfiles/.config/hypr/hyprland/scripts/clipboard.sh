#!/usr/bin/env bash

clamp() {
    local value=$1
    local min=$2
    local max=$3

    (( max < min )) && max=$min
    (( value < min )) && value=$min
    (( value > max )) && value=$max

    printf '%s' "$value"
}

ROFI_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/rofi/clipboard.rasi"
TEMP_CONFIG="${XDG_CACHE_HOME:-$HOME/.cache}/clipboard.rasi"

read -r SCREEN_WIDTH SCREEN_HEIGHT < <(
    hyprctl -j monitors |
        jq -r '.[] | select(.focused == true) | "\(.width) \(.height)"'
)

SCREEN_PADDINGS=3
CURSOR_MARGINS=8
BAR_HEIGHT=30

WIDTH=430
HEIGHT=423

MIN_X=$SCREEN_PADDINGS
MIN_Y=$SCREEN_PADDINGS

MAX_X=$((SCREEN_WIDTH - (WIDTH + SCREEN_PADDINGS)))
MAX_Y=$((SCREEN_HEIGHT - (HEIGHT + BAR_HEIGHT + SCREEN_PADDINGS)))

read -r cx cy < <(hyprctl -j cursorpos | jq -r '"\(.x) \(.y)"')

x=$(clamp "$((cx + CURSOR_MARGINS))" "$MIN_X" "$MAX_X")
y=$(clamp "$((cy - BAR_HEIGHT + CURSOR_MARGINS))" "$MIN_Y" "$MAX_Y")

echo -e "@import \"$ROFI_CONFIG\"\nwindow { x-offset: ${x}px; y-offset: ${y}px; }" > "$TEMP_CONFIG"

hyprctl eval 'hl.config({ input = { follow_mouse = 0 } })'
hyprctl eval 'clipboardRule:set_enabled(true)'

selected=$(cliphist list | rofi -dmenu \
    -display-columns 2 \
    -config "$TEMP_CONFIG")

if [[ -n "$selected" ]]; then
    cliphist decode <<< "$selected" | wl-copy

    active_window=$(hyprctl -j activewindow | jq -r '.class')

    if [[ "$active_window" == "Alacritty" ]]; then
        wtype -M ctrl -M shift -P v -p v -m shift -m ctrl
    else
        wtype -M ctrl -P v -p v -m ctrl
    fi
fi

hyprctl eval 'clipboardRule:set_enabled(false)'
hyprctl eval 'hl.config({ input = { follow_mouse = 1 } })'

# hyprctl eval 'hl.config({ cursor = { no_warps = true } })'
# 
# read -r cx cy < <(hyprctl -j cursorpos | jq -r '"\(.x) \(.y)"')
# 
# active_ws=$(hyprctl -j monitors | jq -c '[.[].activeWorkspace.id]')
# 
# address=$(hyprctl -j clients | jq -r --argjson cx "$cx" --argjson cy "$cy" --argjson ws "$active_ws" '
#     [ .[]
#         | select(.mapped == true and .hidden == false)
# 
#         | select(.workspace.id as $w | $ws | index($w))
#         | select(
#             $cx >= .at[0] and $cx <= (.at[0] + .size[0]) and
#             $cy >= .at[1] and $cy <= (.at[1] + .size[1])
#         )
#     ]
#     | sort_by(.floating, -.focusHistoryID)
#     | last
#     | .address // empty
# ')
# 
# if [[ -n "$address" ]]; then
#     hyprctl dispatch "hl.dsp.focus({ window = \"address:$address\" })"
# fi
# 
# hyprctl eval 'hl.config({ cursor = { no_warps = false } })'


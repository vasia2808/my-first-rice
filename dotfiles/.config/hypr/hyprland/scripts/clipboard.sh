#!/usr/bin/env bash

CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/rofi/clipboard.rasi"

read -r SCREEN_WIDTH SCREEN_HEIGHT < <(
    hyprctl -j monitors |
        jq -r '.[] | select(.focused == true) | "\(.width) \(.height)"'
)

SCREEN_PADDINGS=3
CURSOR_MARGINS=8
BAR_HEIGHT=30

WIDTH=430

MAX_VISIBLE_COUNT=10
VISIBLE_COUNT=$(cliphist list | head -n $MAX_VISIBLE_COUNT | wc -l)
SPACING_COUNT=$(( VISIBLE_COUNT > 1 ? VISIBLE_COUNT - 1 : 0 ))

BORDER_SIZE=2
WINDOW_PADDING=10
INPUTBAR_HEIGHT=34
LISTVIEW_PADDING_TOP=$(( VISIBLE_COUNT > 0 ? 7 : 0 ))
LISTVIEW_SPACING=2
ELEMENT_HEIGHT=34

HEIGHT=$(((BORDER_SIZE * 2 + WINDOW_PADDING * 2) + INPUTBAR_HEIGHT + (LISTVIEW_PADDING_TOP + ELEMENT_HEIGHT * VISIBLE_COUNT + LISTVIEW_SPACING * SPACING_COUNT)))

MIN_X=$SCREEN_PADDINGS
MIN_Y=$SCREEN_PADDINGS

MAX_X=$((SCREEN_WIDTH - (WIDTH + SCREEN_PADDINGS)))
MAX_Y=$((SCREEN_HEIGHT - (HEIGHT + BAR_HEIGHT + SCREEN_PADDINGS)))

read -r cx cy < <(hyprctl -j cursorpos | jq -r '"\(.x) \(.y)"')

x=$((cx + CURSOR_MARGINS))
y=$((cy - BAR_HEIGHT + CURSOR_MARGINS))

if ((x < MIN_X)); then
    x=$MIN_X
elif ((x > MAX_X)); then
    x=$((cx - (WIDTH + CURSOR_MARGINS) + 1))
fi

if ((y < MIN_Y)); then
    y=$MIN_Y
elif ((y > MAX_Y)); then
    y=$((cy - (BAR_HEIGHT + HEIGHT + CURSOR_MARGINS) + 1))
fi

offsets="window { x-offset: ${x}px; y-offset: ${y}px; }"

hyprctl eval 'hl.config({ input = { follow_mouse = 0 } })'
hyprctl eval 'clipboardRule:set_enabled(true)'

while true; do
    selected=$(cliphist list | rofi -dmenu \
        -display-columns 2 \
        -config "$CONFIG" \
        -theme-str "$offsets")
    exit_code=$?

    case "$exit_code" in
        0)
            cliphist decode <<< "$selected" | wl-copy
    
            active_window=$(hyprctl -j activewindow | jq -r '.class')
            active_layout=$(hyprctl devices -j | jq -r '.keyboards[] | select(.main == true) | .active_layout_index')

            hyprctl switchxkblayout current 0
    
            if [[ "$active_window" == "Alacritty" ]]; then
                hyprctl dispatch 'hl.dsp.send_shortcut({ mods = "CTRL + SHIFT", key = "V", window = "activewindow" })'
            else
                hyprctl dispatch 'hl.dsp.send_shortcut({ mods = "CTRL", key = "V", window = "activewindow" })'
            fi

            hyprctl switchxkblayout current $active_layout
            ;;
        10)
            cliphist delete <<< "$selected"
            ;;
    esac

    if (( exit_code != 10 )); then
        break
    fi
done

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


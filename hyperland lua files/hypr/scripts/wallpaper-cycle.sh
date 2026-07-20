#!/bin/bash
WALL_DIR="$HOME/Pictures/wallpapers"
MONITOR="DP-2"

# Grab all preloaded wallpapers into an array
mapfile -t WALLPAPERS < <(find "$WALL_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \))

get_random_wallpaper() {
    local count=${#WALLPAPERS[@]}
    if (( count == 0 )); then
        echo ""
        return
    fi
    echo "${WALLPAPERS[$((RANDOM % count))]}"
}

socat -U - UNIX-CONNECT:"$XDG_RUNTIME_DIR/hypr/${HYPRLAND_INSTANCE_SIGNATURE}/.socket2.sock" | while read -r line; do
    if [[ "$line" == workspace\>\>* ]]; then
        wall=$(get_random_wallpaper)
        if [[ -n "$wall" && -f "$wall" ]]; then
            hyprctl hyprpaper wallpaper "$MONITOR,$wall"
        fi
    fi
done

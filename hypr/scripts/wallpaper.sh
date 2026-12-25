#!/usr/bin/env bash
# Escolher wallpaper com fuzzel (Super + Shift + W)
dir="$HOME/Wallpapers"   # mude aqui se suas imagens estiverem em outra pasta

if [ ! -d "$dir" ]; then
    notify-send "Wallpaper" "Crie a pasta $dir e coloque imagens nela"
    exit 1
fi

img=$(find -L "$dir" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) -printf '%f\n' \
    | sort | fuzzel --dmenu --prompt 'Wallpaper: ') || exit 0

[ -n "$img" ] && wayle wallpaper set "$dir/$img"

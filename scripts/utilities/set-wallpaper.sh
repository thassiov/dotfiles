#!/bin/bash
# Set wallpaper(s) on connected monitors. When the three external screens are present,
# each gets its own wallpaper; any other screen (the laptop panel) gets the default.
# Screens are recognised by size, not output name, so it works on any dock port.

WALLPAPER_DIR="$HOME/.dotfiles/wallpaper"
DEFAULT_WALLPAPER="$WALLPAPER_DIR/Dark-Wallpapers-HD-Free-download.jpg"

# The images are mirrored (flipped horizontally) for the inverted layout: dualup on the left, small on the right.
# Size (as reported by `xrandr --listmonitors`, after rotation) -> wallpaper
#   2560x2880 dualup (square/portrait)  -> right
#   2560x1440 big monitor (primary)     -> center
#   1080x1920 portable monitor, rotated -> left
declare -A BY_SIZE=(
    [2560x2880]="$WALLPAPER_DIR/wallpaper-triple-screen-right-mirrored.png"
    [2560x1440]="$WALLPAPER_DIR/wallpaper-triple-screen-center-mirrored.png"
    [1080x1920]="$WALLPAPER_DIR/wallpaper-triple-screen-left-mirrored.png"
)

# feh consumes positional args in `xrandr --listmonitors` order, so build the
# arg list in that same order.
args=()
matched=0
while read -r _ _ geometry _; do
    if [[ "$geometry" =~ ^([0-9]+)/[0-9]+x([0-9]+)/[0-9]+ ]]; then
        size="${BASH_REMATCH[1]}x${BASH_REMATCH[2]}"
    else
        size=""
    fi
    wallpaper="${BY_SIZE[$size]:-}"
    if [[ -n "$wallpaper" && -f "$wallpaper" ]]; then
        args+=("$wallpaper")
        matched=$((matched + 1))
    else
        args+=("$DEFAULT_WALLPAPER")
    fi
done < <(xrandr --listmonitors | tail -n +2)

if [[ ! -f "$DEFAULT_WALLPAPER" ]]; then
    echo "Error: Wallpaper file not found at $DEFAULT_WALLPAPER" >&2
    exit 1
fi

# All three external screens found: per-monitor wallpapers (plus the default on the laptop).
if [[ $matched -eq 3 ]]; then
    feh --no-fehbg --bg-max "${args[@]}"
    exit 0
fi

feh --no-fehbg --bg-scale "$DEFAULT_WALLPAPER"

#!/bin/sh
xrandr --output eDP-1 --primary --mode 1920x1200 --pos 0x0 --rotate normal --output DP-1 --off --output DP-2 --off --output DP-3 --off --output DP-4 --off --output DP-1-1 --off --output DP-1-2 --off --output DP-1-3 --off --output DP-3-1 --off --output DP-3-2 --off --output DP-3-3 --off

# Laptop only: show the default wallpaper (autorandr does this through its postswitch hook; a manual run does not)
"$HOME/.dotfiles/scripts/utilities/set-wallpaper.sh"

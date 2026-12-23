#!/bin/sh
# Dock on the other laptop port (outputs DP-3-x). Order left to right: dual up, big screen, small screen (rotated), laptop.
# Identified by size: DP-3-1 = dual up 2560x2880, DP-3-2 = big 2560x1440, DP-3-3 = small 1920x1080.
xrandr --output eDP-1 --mode 1920x1200 --pos 6200x840 --rotate normal --output DP-1 --off --output DP-2 --off --output DP-3 --off --output DP-4 --off --output DP-1-1 --off --output DP-1-2 --off --output DP-1-3 --off --output DP-3-1 --mode 2560x2880 --pos 0x0 --rotate normal --output DP-3-2 --primary --mode 2560x1440 --rate 120 --pos 2560x720 --rotate normal --output DP-3-3 --mode 1920x1080 --pos 5120x480 --rotate right

# Set the per-screen wallpapers for this layout (autorandr does this through its postswitch hook; a manual run does not)
"$HOME/.dotfiles/scripts/utilities/set-wallpaper.sh"

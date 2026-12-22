#!/bin/sh

# Hint: use arandr; see ~/.screenlayout

# On the right
xrandr --output eDP-1 --primary --mode 1920x1200 --pos 0x2000 --rotate normal \
    --output DP-3-1 --mode 3840x2160 --pos 1920x920 --rotate normal \
    --output DP-1 --off \
    --output DP-2 --off \
    --output DP-3 --off \
    --output DP-3-2 --off \
    --output DP-3-3 --off \
    --output DP-4 --off \
    --output HDMI-1 --off

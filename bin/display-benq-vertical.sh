#!/bin/sh

# BenQ on the right of the laptop, rotated clockwise.
#
# Hint: use wdisplays to try a layout, 'swaymsg -t get_outputs' to read it.

set -e

# Matched by name, not by port: DP-5 can change with the dock or the cable.
benq='BNQ BenQ EW2780U 31L02900019'

swaymsg "output eDP-1 enable mode 1920x1200 position 0 1900 transform normal"
swaymsg "output \"$benq\" enable mode 3840x2160 position 1920 0 transform 90"

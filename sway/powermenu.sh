#!/usr/bin/env bash

# The options to show in the menu
entries=" Lock\n Suspend\n󰈆 Log Out\n Reboot\n⏻ Power Off"

# Open Wofi in dmenu mode and get the selected option
# We override the width and height here so it forms a nice, compact box
selected=$(echo -e "$entries" | wofi --show dmenu --prompt "Power Menu" --width 250 --height 220)

# GitHub Dark swaylock configuration
# -c = background (#0d1117)
# --ring-color = Primer Blue (#58a6ff)
# --key-hl-color = Primer Coral (#f9826c)
LOCKER="swaylock -f -c 0d1117 --ring-color 58a6ff --key-hl-color f9826c --line-color 00000000 --inside-color 00000000 --separator-color 00000000"

case $selected in
    " Lock")
        eval $LOCKER ;;
    " Suspend")
        # Lock the screen first, THEN suspend
        eval $LOCKER & systemctl suspend ;;
    "󰈆 Log Out")
        swaymsg exit ;;
    " Reboot")
        systemctl reboot ;;
    "⏻ Power Off")
        systemctl poweroff ;;
esac
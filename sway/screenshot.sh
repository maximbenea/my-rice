#!/usr/bin/env bash

# Ensure the screenshots directory exists
mkdir -p "$HOME/Pictures/Screenshots"

# Define the filename with a timestamp
FILE="$HOME/Pictures/Screenshots/screenshot_$(date +%Y%m%d_%H%M%S).png"

if [ "$1" = "full" ]; then
    # Capture full screen, pipe to 'tee' (saves to file) AND pipe to wl-copy (clipboard)
    grim - | tee "$FILE" | wl-copy -t image/png
    notify-send -i "$FILE" "Screenshot Taken" "Full screen saved and copied."
    
elif [ "$1" = "select" ]; then
    # Launch slurp to select an area, then capture that specific area
    # If pressed Escape in slurp, it aborts silently without overwriting the clipboard
    if REGION=$(slurp); then
        grim -g "$REGION" - | tee "$FILE" | wl-copy -t image/png
        notify-send -i "$FILE" "Screenshot Taken" "Selection saved and copied."
    fi
fi
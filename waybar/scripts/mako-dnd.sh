#!/bin/bash

# Check if do-not-disturb is in the active modes list
if makoctl mode | grep -q "do-not-disturb"; then
    # DND is ON: Send the crossed-out bell and assign the "dnd" class
    echo '{"text": "", "class": "dnd", "tooltip": "Do Not Disturb: ON"}'
else
    # DND is OFF: Send the regular bell and assign the "default" class
    echo '{"text": "", "class": "default", "tooltip": "Do Not Disturb: OFF"}'
fi

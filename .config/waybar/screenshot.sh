#!/bin/bash
# pick area -> copy to clipboard, also save file as backup

DIR="$HOME/Pictures/screenshots"
FILE="$DIR/shot-$(date +%F_%H%M%S).png"
mkdir -p "$DIR"

# select area, copy to clipboard AND save to disk (-c copies, file arg saves)
# notify on success/fail if a notification daemon is running
if COMMAND=$(grim -g "$(slurp)" - | tee "$FILE" | wl-copy 2>/dev/null); then
    notify-send "Screenshot" "copied to clipboard + saved to $FILE" 2>/dev/null
else
    notify-send "Screenshot" "cancelled or failed" -u low 2>/dev/null
fi


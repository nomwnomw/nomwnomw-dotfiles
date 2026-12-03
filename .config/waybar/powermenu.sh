#!/bin/bash
# ~/.config/waybar/powermenu.sh

entries="Shutdown
Reboot
Logout
Suspend"

chosen=$(echo -e "$entries" | \
    wofi --dmenu \
         --style ~/.config/wofi/style-power.css \
         -I \
         -p "" \
         -o 0.4 \
         -L 4)

case "$chosen" in
    Shutdown) sudo poweroff ;;
    Reboot)   sudo reboot ;;
    Logout)   hyprctl dispatch exit ;;
    Suspend)  sudo zzz ;;
esac


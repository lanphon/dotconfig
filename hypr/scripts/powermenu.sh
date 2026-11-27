#!/usr/bin/env bash
# SUPER+M power menu.
# Wofi is the visible confirmation step: nothing is closed until you pick
# an entry. "Logout" then hands off to hyprshutdown for a graceful exit.

set -u

choice=$(
    printf '%s\n' Lock Logout Reboot Shutdown Cancel |
        wofi --dmenu \
            --define normal_window=false \
            --define layer=overlay \
            --prompt 'Power' \
            --width 240 \
            --height 280 \
            --cache-file /dev/null \
            --insensitive
)

case "$choice" in
Lock) exec hyprlock ;;
Logout) exec hyprshutdown ;;
Reboot) exec systemctl reboot ;;
Shutdown) exec systemctl poweroff ;;
*) exit 0 ;;
esac

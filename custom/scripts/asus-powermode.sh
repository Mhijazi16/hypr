#!/usr/bin/env bash
# M5 key -> cycle ASUS power/platform profile (Quiet -> Balanced -> Performance)
# Shows a notification with the new profile.

asusctl profile next >/dev/null 2>&1

profile=$(asusctl profile get 2>/dev/null | grep -oP 'Active profile:\s*\K\S+')

case "$profile" in
    Quiet)       icon="power-profile-power-saver"; emoji="🔋" ;;
    Balanced)    icon="power-profile-balanced";    emoji="⚖️" ;;
    Performance) icon="power-profile-performance"; emoji="🚀" ;;
    *)           icon="dialog-information";        emoji="❓" ;;
esac

notify-send -a "asusctl" -i "$icon" \
    -h string:x-canonical-private-synchronous:asus-profile \
    "Power Mode" "${emoji} ${profile:-unknown}"

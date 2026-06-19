#!/usr/bin/env bash
# M4 key -> toggle custom fan curves ON/OFF for the currently active profile.
# ON  = asusctl's custom fan curve is applied.
# OFF = laptop firmware default fan behavior.
# Shows a notification with the new state.

profile=$(asusctl profile get 2>/dev/null | grep -oP 'Active profile:\s*\K\S+')

# Read current enabled state from the CPU fan line: "CPU: enabled: false, ..."
state=$(asusctl fan-curve --get-enabled 2>/dev/null | grep -oP 'CPU: enabled:\s*\K\w+' | head -1)

if [ "$state" = "true" ]; then
    asusctl fan-curve --mod-profile "$profile" --enable-fan-curves false >/dev/null 2>&1
    notify-send -a "asusctl" -i "temperature-symbolic" \
        -h string:x-canonical-private-synchronous:asus-fan \
        "Fan Curve" "❄️ Custom curve OFF — firmware default (${profile})"
else
    asusctl fan-curve --mod-profile "$profile" --enable-fan-curves true >/dev/null 2>&1
    notify-send -a "asusctl" -i "temperature-symbolic" \
        -h string:x-canonical-private-synchronous:asus-fan \
        "Fan Curve" "🌀 Custom curve ON (${profile})"
fi

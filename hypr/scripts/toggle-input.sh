#!/bin/bash
# toggle-input.sh - Toggle touchpad device and cursor visibility

DEVICE="synps/2-synaptics-touchpad"

# Parse current enabled state (int: 0 or int: 1)
STATE=$(hyprctl getoption "device:${DEVICE}:enabled" | awk '/int:/ {print $3}')

if [[ "$STATE" == "1" ]]; then
    hyprctl keyword "device:${DEVICE}:enabled" false
    # Optionally also hide cursor:
    # hyprctl keyword "cursor:no_hardware_cursors" true
    notify-send "Input disabled" \
        -i /usr/share/icons/Arc/status/symbolic/touchpad-disabled-symbolic.svg
else
    hyprctl keyword "device:${DEVICE}:enabled" true
    # hyprctl keyword "cursor:no_hardware_cursors" false
    notify-send "Input enabled" \
        -i /usr/share/icons/Arc/devices/symbolic/input-touchpad-symbolic.svg
fi

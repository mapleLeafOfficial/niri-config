#!/bin/bash
# 切换触控板状态的脚本
# This version avoids deleting lines to prevent triggering backups.
# It toggles the comment state of the 'off' line within the touchpad block.

CONFIG_FILE=~/.config/niri/config.kdl
STATE_FILE=~/.touchpad_state

# Ensure the state file exists and reflects the actual config.
if [ ! -f "$STATE_FILE" ]; then
    if sed -n '/touchpad {/,/}/p' "$CONFIG_FILE" | grep -q '^[[:space:]]*off[[:space:]]*$'; then
        echo "disabled" > "$STATE_FILE"
    else
        echo "enabled" > "$STATE_FILE"
    fi
fi

CURRENT_STATE=$(cat "$STATE_FILE")

if [ "$CURRENT_STATE" = "enabled" ]; then
    # Disable the touchpad.
    # Check if a commented 'off' line exists.
    if sed -n '/touchpad {/,/}/p' "$CONFIG_FILE" | grep -q '^[[:space:]]*\/\/.*off'; then
        # If it exists, uncomment it.
        sed -i '/touchpad {/,/}/s/^[[:space:]]*\/\/.*off/        off/' "$CONFIG_FILE"
    else
        # If it doesn't exist, add a new 'off' line.
        sed -i '/touchpad {/a\        off' "$CONFIG_FILE"
    fi
    echo "disabled" > "$STATE_FILE"
    notify-send "Touchpad" "触控板已禁用" || echo "触控板已禁用"
else
    # Enable the touchpad by commenting out the 'off' line.
    sed -i '/touchpad {/,/}/s/^[[:space:]]*off/        \/\/off/' "$CONFIG_FILE"
    echo "enabled" > "$STATE_FILE"
    notify-send "Touchpad" "触控板已启用" || echo "触控板已启用"
fi

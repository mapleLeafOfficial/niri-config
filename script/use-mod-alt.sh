#!/bin/bash
bash ~/.config/niri/script/niri-switch-mod.sh --mod=Alt

if command -v notify-send &>/dev/null; then
    notify-send "Niri Mod Key 已切换为 Alt"
fi


#!/bin/bash

swaylock --daemonize \
  --image="$HOME/.wallpaper/wallpaper.png" \
  --effect-blur=7x5 \
  --indicator \
  --indicator-radius=100 \
  --indicator-thickness=7 \
  --ring-color=4c7899 \
  --inside-color=00000088 \
  --line-color=00000000 \
  --separator-color=00000000 \
  --text-color=ffffff \
  --clock \
  --datestr="%Y-%m-%d" \
  --timestr="%H:%M:%S"



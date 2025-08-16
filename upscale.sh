#!/usr/bin/env bash
set -euo pipefail

DISPLAY_NAME=${1:-"eDP-1"}
MODE_NAME="fake1080p"

# Modeline gerada via cvt 1920 1080 60
MODEL="173.00 1920 2048 2248 2576 1080 1083 1088 1120 -hsync +vsync"

if ! xrandr | grep -q "$MODE_NAME"; then
  xrandr --newmode "$MODE_NAME" $MODEL
fi

if ! xrandr | grep -q "${DISPLAY_NAME}.*$MODE_NAME"; then
  xrandr --addmode "$DISPLAY_NAME" "$MODE_NAME"
fi

xrandr --output "$DISPLAY_NAME" --mode "$MODE_NAME"

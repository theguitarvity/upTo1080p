#!/bin/bash

DISPLAY_NAME="eDP-1"

# Cria o modo 1080p se ainda não existir
xrandr | grep -q "fake1080p" || xrandr --newmode "fake1080p" 173.00 1920 2048 2248 2576 1080 1083 1088 1120 -hsync +vsync

# Adiciona o modo à tela se ainda não estiver
xrandr | grep -q "${DISPLAY_NAME}.*fake1080p" || xrandr --addmode "$DISPLAY_NAME" "fake1080p"

# Aplica a resolução
xrandr --output "$DISPLAY_NAME" --mode "fake1080p"

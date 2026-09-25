#!/usr/bin/env bash

function kitty-panel() {
  local command="$1"

  kitty +kitten panel \
    --edge=center \
    --layer=overlay \
    --focus-policy=exclusive \
    --margin-top=200 \
    --margin-bottom=200 \
    --margin-left=400 \
    --margin-right=400 \
    sh -c "$command"
}

menu=$(echo -e "\tNetwork\n󰂯\tBluetooth\n\tOutput\n\tInput" | walker -d -n --maxheight 250 --minwidth 300)

case $menu in
  *"Network") kitty-panel wlctl ;;
  *"Bluetooth") kitty-panel bluetui ;;
  *"Output") kitty-panel "wiremix -T playback output configuration" ;;
  *"Input") kitty-panel "wiremix -T recording input configuration -v recording" ;;
esac


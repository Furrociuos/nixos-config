#!/bin/bash

STEAM_MULTIPLE_XWAYLANDS=1 \
  gamescope -f -w 1920 -h 1080 -r 120 -e \
  --mangoapp \
  --force-grab-cursor \
  --backend wayland \
  --xwayland-count 2 \
  -- env SteamDeck=0 steam -steamdeck -steamos3

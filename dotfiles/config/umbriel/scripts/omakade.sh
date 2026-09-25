#!/usr/bin/env bash

if [ $(pgrep omakade) ]; then
  pkill omakade
else
  omakade --couch
fi

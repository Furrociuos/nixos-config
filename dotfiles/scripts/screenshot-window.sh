#!/usr/bin/env bash

wayshot --toplevel $(umbriel workspaces --json | jq -r '.[] | select(.focused) | .focused_window') $HOME/Pictures/Screenshots/

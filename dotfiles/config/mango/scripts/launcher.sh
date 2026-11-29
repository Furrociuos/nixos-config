#!/usr/bin/env bash

if [ -z $(pgrep flex-launcher) ]; then
  flex-launcher
fi

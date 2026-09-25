#!/usr/bin/env bash

if [ $(mmsg get focusing-client | jq -r '.appid') == "io.github.tsouth89.Omakade" ]; then
  echo "app found"
  mmsg dispatch killclient
else
  echo "app not found"
  omakade --couch
fi

#!/bin/bash

FILE="$1"
LINE="${2#+}"

if [ -n "$LINE" ]; then
  alacritty -e nvim "+$LINE" "$FILE"
else
  alacritty -e nvim "$FILE"
fi

#!/usr/bin/zsh

# Laptop display
current=$(brightnessctl get)
max=$(brightnessctl max)

if (( max == 0 )); then
    exit 1
fi

currentPercent=$((current * 100 / max))

if (( currentPercent <= 50 )); then
    target=100
else
    target=50
fi

# Set laptop brightness
brightnessctl set "${target}%" > /dev/null 2>&1

# Set external monitor brightness
ddcutil setvcp 10 "$target" > /dev/null 2>&1

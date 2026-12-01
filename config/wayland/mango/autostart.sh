#!/bin/bash
set +e

# Screen sharing
systemctl --user restart xdg-desktop-portal &
/usr/lib/xdg-desktop-portal-wlr  >/dev/null 2>&1 &

# wallpaper
swaybg -i ~/Media/wp/wallpaper.jpg >/dev/null 2>&1 &

# top bar
waybar >/dev/null 2>&1 &

# keep clipboard content
wl-paste --type text --watch cliphist store >/dev/null 2>&1 &
wl-paste --type image --watch cliphist store >/dev/null 2>&1 &

# Notification demon
mako >/dev/null 2>&1 &

# Always start terminal
alacritty >/dev/null 2>&1 &

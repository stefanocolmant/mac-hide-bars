#!/usr/bin/env bash
# Restore the macOS menu bar (top) and Dock (bottom) to always visible.
set -e

# Dock: back to always shown, default delay.
defaults write com.apple.dock autohide -bool false
defaults delete com.apple.dock autohide-delay 2>/dev/null || true
killall Dock

# Menu bar: always shown.
defaults write NSGlobalDomain _HIHideMenuBar -bool false

echo "Menu bar + Dock restored to always visible."
echo "If the menu bar is still hidden, log out and back in."

#!/usr/bin/env bash
# Hide the macOS menu bar (top) and Dock (bottom). They auto-show when you push
# the mouse to that screen edge. Undo with: ~/show-bars.sh
set -e

# Dock: auto-hide, and remove the slide-in delay so it's snappy.
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
killall Dock

# Menu bar: always auto-hide.
defaults write NSGlobalDomain _HIHideMenuBar -bool true

echo "Menu bar + Dock set to auto-hide."
echo "If the menu bar is still showing, log out and back in (or toggle once in"
echo "System Settings > Control Center > 'Automatically hide and show the menu bar')."

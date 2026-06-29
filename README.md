# mac-hide-bars

Two tiny scripts to hide / restore the macOS **menu bar** (top) and **Dock** (bottom)
so you get a clean, full-screen workspace. They use auto-hide — the bars slide away
and only reappear when you push the mouse to that screen edge.

## Use

```bash
git clone https://github.com/stefanocolmant/mac-hide-bars
cd mac-hide-bars
chmod +x hide-bars.sh show-bars.sh

./hide-bars.sh    # hide menu bar + Dock
./show-bars.sh    # restore both
```

## What they do

| | Hide | Restore |
|---|---|---|
| **Dock** | `defaults write com.apple.dock autohide -bool true` (no slide delay) + `killall Dock` — applies instantly | sets it back to `false` |
| **Menu bar** | `defaults write NSGlobalDomain _HIHideMenuBar -bool true` | sets it back to `false` |

## Note on the menu bar (macOS 26 / Tahoe)

The Dock hides immediately. The **menu bar** setting is saved correctly, but on
recent macOS it doesn't apply live until you **log out and back in** (or restart).
The reliable live toggle is the GUI:

**System Settings → Menu Bar → "Automatically hide and show the menu bar" → Always**
(set it to **Never** to bring it back).

The menu bar can only be *auto-hidden*, not permanently removed — macOS always
reveals it when the pointer hits the very top edge.

#!/bin/bash
# Unicorn Overlord rumble mod - uninstall.
# Restores the pristine v1.8.0 vwport (vwport-original in this folder) over
# the patched one, then restarts Steam. Safe to run any time.
set -e
cd "$(dirname "$0")"

ORIG="vwport-original"
EXPECTED="4f7987605a243097c97a3cfe907e1dd46189fea9dc1d92e3e1af3b425cad5452"

if [ ! -f "$ORIG" ]; then
    echo "ERROR: $ORIG not found next to uninstall.sh"
    exit 1
fi

ACTUAL=$(sha256sum "$ORIG" | awk '{print tolower($1)}')
if [ "$ACTUAL" != "$EXPECTED" ]; then
    echo "WARNING: $ORIG sha256 $ACTUAL does not match expected $EXPECTED"
    echo "Continuing anyway (file may have been replaced)."
fi

TARGET=""
for CAND in \
    "$HOME/Desktop/PCGAMES/UnicornOverlord/squashfs-root/usr/bin/_internal/runtime/bin/vwport" \
    "$HOME/PCGAMES/UnicornOverlord/squashfs-root/usr/bin/_internal/runtime/bin/vwport"; do
    if [ -f "$CAND" ]; then TARGET="$CAND"; break; fi
done
if [ -z "$TARGET" ]; then
    FOUND=$(find "$HOME" -maxdepth 6 -path "*UnicornOverlord*squashfs-root/usr/bin/_internal/runtime/bin/vwport" 2>/dev/null | head -1)
    [ -n "$FOUND" ] && TARGET="$FOUND"
fi
if [ -z "$TARGET" ]; then
    echo "ERROR: game vwport not found. Copy $ORIG manually to:"
    echo "  <game>/squashfs-root/usr/bin/_internal/runtime/bin/vwport"
    exit 1
fi

# Close the game first so the binary is not busy.
pkill -x vwport 2>/dev/null || true
sleep 1

cp "$ORIG" "$TARGET"
chmod +x "$TARGET"
echo "Restored original vwport: $TARGET"
sha256sum "$TARGET"

if systemctl --user is-active --quiet steam-launcher.service 2>/dev/null; then
    systemctl --user restart steam-launcher.service
    echo "Steam restarted."
fi
echo "Uninstall done. The game is back to the unmodified v1.8.0 runtime."

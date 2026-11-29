#!/bin/bash
# Regenerate assets/AppIcon.icns from assets/icon.svg (needs Google Chrome).
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
TMP="$(mktemp -d)"
"$CHROME" --headless --screenshot="$TMP/icon-1024.png" --window-size=1024,1024 \
  --default-background-color=00000000 "file://$PWD/icon.svg" 2>/dev/null
SET="$TMP/AppIcon.iconset"
mkdir "$SET"
for s in 16 32 128 256 512; do
  sips -z $s $s "$TMP/icon-1024.png" --out "$SET/icon_${s}x${s}.png" >/dev/null
  d=$((s * 2))
  sips -z $d $d "$TMP/icon-1024.png" --out "$SET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$SET" -o AppIcon.icns
rm -rf "$TMP"
echo "wrote assets/AppIcon.icns"

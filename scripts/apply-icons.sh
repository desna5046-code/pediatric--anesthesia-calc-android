#!/usr/bin/env bash
set -euo pipefail

RES_DIR="android/app/src/main/res"
SRC_DIR="assets/android-res"

if [ ! -d "$RES_DIR" ]; then
  echo "Android res directory not found: $RES_DIR"
  exit 1
fi

for density in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  mkdir -p "$RES_DIR/mipmap-$density"
  cp -f "$SRC_DIR/mipmap-$density/ic_launcher.png" "$RES_DIR/mipmap-$density/ic_launcher.png"
  cp -f "$SRC_DIR/mipmap-$density/ic_launcher_round.png" "$RES_DIR/mipmap-$density/ic_launcher_round.png"
  cp -f "$SRC_DIR/mipmap-$density/ic_launcher_foreground.png" "$RES_DIR/mipmap-$density/ic_launcher_foreground.png"
done

echo "Icons applied to Android mipmap folders."

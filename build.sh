#!/bin/zsh
set -euo pipefail

cd "$(dirname "$0")"
app="ClipShot.app"

rm -rf "$app"
mkdir -p "$app/Contents/MacOS"
cp Info.plist "$app/Contents/Info.plist"
swiftc -O -swift-version 5 -framework AppKit -framework Carbon main.swift -o "$app/Contents/MacOS/ClipShot"
codesign --force --sign - "$app"
echo "Built $PWD/$app"

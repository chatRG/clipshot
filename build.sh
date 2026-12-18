#!/bin/zsh
set -euo pipefail

cd "$(dirname "$0")"
app="ClipShot.app"

rm -rf "$app" build
mkdir -p "$app/Contents/MacOS" build
cp Info.plist "$app/Contents/Info.plist"

for arch in arm64 x86_64; do
	swiftc -O -swift-version 5 -target "$arch-apple-macos13.0" -framework AppKit main.swift -o "build/ClipShot-$arch"
done

lipo -create build/ClipShot-arm64 build/ClipShot-x86_64 -output "$app/Contents/MacOS/ClipShot"
rm -rf build
codesign --force --sign - "$app"
echo "Built $PWD/$app"

# ClipShot

Menu-bar switch that makes every macOS screenshot go straight to the clipboard, with no file written to disk.

[![Download ClipShot for macOS](https://img.shields.io/badge/Download-ClipShot.pkg-blue?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/chatRG/clipshot/releases/latest/download/ClipShot.pkg)

## How it works

ClipShot flips macOS's own screenshot destination (`com.apple.screencapture` → `target`) between Clipboard and File.

- **On** — ⌘⇧3 (full screen), ⌘⇧4 (area or window), ⌘⇧5 (toolbar captures) and ⌘⇧6 (Touch Bar) all copy the capture to the clipboard and write nothing to disk.
- **Off** — stock macOS: screenshots are saved to Desktop, or wherever the ⌘⇧5 Options menu points.

The menu-bar camera icon opens a menu with one checkbox, **Copy screenshots to clipboard**. Click it to toggle; click **Quit ClipShot** to exit. The checkbox always reflects the real macOS setting, even if you change "Save to" from the ⌘⇧5 toolbar yourself.

The setting is macOS's, so it stays in effect after ClipShot quits — the app is only needed to flip it.

## Install

1. Click the download button above (or open the [latest release](https://github.com/chatRG/clipshot/releases/latest)) to get `ClipShot.pkg`.
2. Double-click `ClipShot.pkg`, click **Install** — `ClipShot.app` lands in Applications.
3. If macOS blocks the package because the app is ad-hoc signed and not notarized: allow it in System Settings ▸ Privacy & Security ▸ **Open Anyway** (macOS 14 and earlier: right-click `ClipShot.pkg` ▸ Open).
4. Open ClipShot from Applications; the camera icon appears in the menu bar.

`.app` bundles are folders and GitHub release assets must be single files, so the app ships in Apple's standard one-click installer (`ClipShot.pkg`).

Add it to Login Items if you want it always running.

If you turned off the built-in "Save picture of screen as a file" or "Save picture of selected area as a file" shortcuts for an earlier ClipShot build, turn them back on in System Settings ▸ Keyboard ▸ Keyboard Shortcuts ▸ Screenshots. ClipShot now uses macOS's own capture, so those shortcuts must be enabled.

## Build from source

Needs Xcode Command Line Tools (`xcode-select --install`).

```
./build.sh
open ClipShot.app
```

`build.sh` compiles a universal (arm64 + x86_64) binary and ad-hoc signs `ClipShot.app`. Pushing a `v*` tag runs `.github/workflows/release.yml`, which builds the app, packages it as `ClipShot.pkg`, and attaches that to the GitHub release.

# ClipShot

![ClipShot — Screenshot. Paste. Done. Every capture goes to your clipboard; nothing lands on your Desktop.](docs/hero.png)

Menu-bar switch that sends every macOS screenshot straight to the clipboard, with no file written to disk.

[![Download ClipShot for macOS](https://img.shields.io/badge/Download-ClipShot.dmg-blue?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/chatRG/clipshot/releases/latest/download/ClipShot.dmg)

## How it works

ClipShot switches macOS's own screenshot destination (`com.apple.screencapture` → `target-screenshot`, plus the legacy `target` key on older systems) between Clipboard and File.

- **On (default)** — ⌘⇧3 (full screen), ⌘⇧4 (area or window), ⌘⇧5 (toolbar) and ⌘⇧6 (Touch Bar) copy the capture to the clipboard and write nothing to disk.
- **Off** — stock macOS: screenshots go to Desktop, or wherever the ⌘⇧5 Options menu points.

The menu has two switches, both ticked by default after the first launch:

- **Copy screenshots to clipboard**
- **Don't save it to disk**

macOS can only send a screenshot to one destination at a time, so the two switches are two sides of the same setting: unchecking either returns screenshots to normal file saving, checking either puts them back on the clipboard.

The setting is macOS's, so it stays in effect after ClipShot quits. Open ClipShot once after installing and it enables clipboard mode by itself. Screen recordings are not affected and still save to disk.

## Install

1. Download **ClipShot.dmg** with the button above (or from the [latest release](https://github.com/chatRG/clipshot/releases/latest)).
2. Open the DMG and drag **ClipShot** onto the **Applications** folder.
3. Open ClipShot from Applications. The app is ad-hoc signed, not notarized, so macOS blocks the first launch: allow it in **System Settings ▸ Privacy & Security ▸ Open Anyway** (macOS 15 and later), or right-click it and choose **Open** on older versions.
4. The camera icon appears in the menu bar with both switches ticked. Add ClipShot to **Login Items** if you want it always running.

## Build from source

Needs Xcode Command Line Tools (`xcode-select --install`).

```
./build.sh
open ClipShot.app
```

`build.sh` compiles a universal (arm64 + x86_64) binary and ad-hoc signs `ClipShot.app`. Pushing a `v*` tag runs `.github/workflows/release.yml`, which builds the app, makes `ClipShot.dmg` with an Applications drop target, and attaches it to the GitHub release.

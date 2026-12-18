# ClipShot

Menu-bar app that makes ⌘⇧4 copy the selected area to the clipboard instead of saving a file.

## Build (on macOS)

Needs Xcode Command Line Tools (`xcode-select --install`).

```
chmod +x build.sh
./build.sh
open ClipShot.app
```

Move `ClipShot.app` to `/Applications` and add it to Login Items if you want it always running.

## One-time setup

macOS claims ⌘⇧4 for itself, so turn its built-in action off:

System Settings ▸ Keyboard ▸ Keyboard Shortcuts ▸ Screenshots ▸ uncheck **Save picture of selected area as a file**

ClipShot registers its own ⌘⇧4 and runs `screencapture -i -c`: drag a selection (Space switches to window mode, Esc cancels) and the image goes straight to the clipboard.

## Permission

The first capture asks for Screen Recording permission; allow it in System Settings ▸ Privacy & Security ▸ Screen Recording, then relaunch ClipShot if captures fail.

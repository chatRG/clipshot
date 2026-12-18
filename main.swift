import AppKit
import Foundation

let targetDomain = "com.apple.screencapture" as CFString
let targetKey = "target" as CFString

func screenshotTarget() -> String? {
    CFPreferencesSynchronize(targetDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    return CFPreferencesCopyValue(targetKey, targetDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost) as? String
}

func setScreenshotTarget(_ target: String) {
    CFPreferencesSetValue(targetKey, target as CFString, targetDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    CFPreferencesSynchronize(targetDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/killall")
    process.arguments = ["SystemUIServer"]
    try? process.run()
    process.waitUntilExit()
}

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private var statusItem: NSStatusItem!
    private var toggleItem: NSMenuItem!

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.image = NSImage(systemSymbolName: "camera.viewfinder", accessibilityDescription: "ClipShot")

        toggleItem = NSMenuItem(title: "Copy screenshots to clipboard", action: #selector(toggle), keyEquivalent: "")
        toggleItem.target = self

        let menu = NSMenu()
        menu.delegate = self
        menu.addItem(toggleItem)
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit ClipShot", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu
    }

    func menuWillOpen(_ menu: NSMenu) {
        refreshToggle()
    }

    @objc private func toggle() {
        setScreenshotTarget(isClipboard ? "file" : "clipboard")
        refreshToggle()
    }

    private var isClipboard: Bool {
        screenshotTarget() == "clipboard"
    }

    private func refreshToggle() {
        toggleItem.state = isClipboard ? .on : .off
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()

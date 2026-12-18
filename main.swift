import AppKit
import Foundation

let captureDomain = "com.apple.screencapture" as CFString
let targetKeys = ["target-screenshot", "target"]

func screenshotTarget() -> String? {
    CFPreferencesSynchronize(captureDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    for key in targetKeys {
        if let value = CFPreferencesCopyValue(key as CFString, captureDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost) as? String {
            return value
        }
    }
    return nil
}

func setScreenshotTarget(_ target: String) {
    for key in targetKeys {
        CFPreferencesSetValue(key as CFString, target as CFString, captureDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    }
    CFPreferencesSynchronize(captureDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/killall")
    process.arguments = ["SystemUIServer"]
    try? process.run()
    process.waitUntilExit()
}

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private var statusItem: NSStatusItem!
    private var copyItem: NSMenuItem!
    private var saveItem: NSMenuItem!
    private let enabledKey = "enabled"

    func applicationDidFinishLaunching(_ notification: Notification) {
        let defaults = UserDefaults.standard
        if defaults.object(forKey: enabledKey) == nil {
            defaults.set(true, forKey: enabledKey)
        }
        if defaults.bool(forKey: enabledKey) && screenshotTarget() != "clipboard" {
            setScreenshotTarget("clipboard")
        }

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.image = NSImage(systemSymbolName: "camera.viewfinder", accessibilityDescription: "ClipShot")

        copyItem = NSMenuItem(title: "Copy screenshots to clipboard", action: #selector(toggle), keyEquivalent: "")
        copyItem.target = self
        saveItem = NSMenuItem(title: "Don't save it to disk", action: #selector(toggle), keyEquivalent: "")
        saveItem.target = self

        let menu = NSMenu()
        menu.delegate = self
        menu.addItem(copyItem)
        menu.addItem(saveItem)
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit ClipShot", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu
    }

    func menuWillOpen(_ menu: NSMenu) {
        refresh()
    }

    @objc private func toggle() {
        let enabled = screenshotTarget() != "clipboard"
        UserDefaults.standard.set(enabled, forKey: enabledKey)
        setScreenshotTarget(enabled ? "clipboard" : "file")
        refresh()
    }

    private func refresh() {
        let on = screenshotTarget() == "clipboard"
        copyItem.state = on ? .on : .off
        saveItem.state = on ? .on : .off
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()

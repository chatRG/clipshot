import AppKit
import Carbon

let hotKeySignature = OSType(0x434C4950)

func captureToClipboard() {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/sbin/screencapture")
    process.arguments = ["-i", "-c"]
    try? process.run()
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var hotKey: EventHotKeyRef?

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.image = NSImage(systemSymbolName: "camera.viewfinder", accessibilityDescription: "ClipShot")

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "⌘⇧4 copies the selection to the clipboard", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Nothing is written to disk", action: nil, keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Turn off the macOS ⌘⇧4 shortcut once:", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "System Settings ▸ Keyboard ▸ Keyboard Shortcuts ▸ Screenshots", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Uncheck “Save picture of selected area as a file”", action: nil, keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit ClipShot", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu

        var eventType = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
        InstallEventHandler(GetApplicationEventTarget(), { _, _, _ in
            captureToClipboard()
            return noErr
        }, 1, &eventType, nil, nil)

        RegisterEventHotKey(
            UInt32(kVK_ANSI_4),
            UInt32(cmdKey | shiftKey),
            EventHotKeyID(signature: hotKeySignature, id: 1),
            GetApplicationEventTarget(),
            0,
            &hotKey
        )
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()

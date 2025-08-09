import Cocoa
import AVFoundation

class AppDelegate: NSObject, NSApplicationDelegate {

    var statusItem: NSStatusItem!
    let menu = NSMenu()
    var audioRecorder: AudioRecorder!

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        // Create the status bar item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "mic.fill", accessibilityDescription: "Meeting Recorder")
        }

        // Create the menu
        menu.addItem(NSMenuItem(title: "Start Recording", action: #selector(startRecording), keyEquivalent: "r"))
        menu.addItem(NSMenuItem(title: "Stop Recording", action: #selector(stopRecording), keyEquivalent: "s"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))

        statusItem.menu = menu

        // Initialize the audio recorder
        audioRecorder = AudioRecorder()

        // Initial state of menu items
        updateMenu(isRecording: false)
    }

    @objc func startRecording() {
        // In a real app, you'd handle potential errors here
        try? audioRecorder.startRecording()
        updateMenu(isRecording: true)
    }

    @objc func stopRecording() {
        audioRecorder.stopRecording()
        updateMenu(isRecording: false)
    }

    func updateMenu(isRecording: Bool) {
        menu.item(withTitle: "Start Recording")?.isEnabled = !isRecording
        menu.item(withTitle: "Stop Recording")?.isEnabled = isRecording
    }
}

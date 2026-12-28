import AppKit
@preconcurrency import ApplicationServices
import Carbon.HIToolbox

/// Mission Control owns the keyboard while it is up: a panel drawn over it
/// can be made key but never receives a keystroke. There is no public API for
/// its state, so this reads the Dock's accessibility tree, which gains a child
/// identified as "mc" for as long as Mission Control is showing.
@MainActor
public enum MissionControl {
    private static let pollInterval: TimeInterval = 0.05
    private static let dismissTimeout: TimeInterval = 1

    public static var isActive: Bool {
        guard AXIsProcessTrusted(),
              let dock = NSRunningApplication.runningApplications(
                  withBundleIdentifier: "com.apple.dock"
              ).first
        else {
            return false
        }

        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(
            AXUIElementCreateApplication(dock.processIdentifier),
            kAXChildrenAttribute as CFString,
            &value
        ) == .success, let children = value as? [AXUIElement] else {
            return false
        }

        return children.contains { child in
            var identifier: CFTypeRef?
            return AXUIElementCopyAttributeValue(
                child,
                kAXIdentifierAttribute as CFString,
                &identifier
            ) == .success && identifier as? String == "mc"
        }
    }

    /// Runs `action` right away, or once Mission Control has been closed.
    ///
    /// Closing goes through the Dock's own Escape handling. If it is still up
    /// after the timeout, `action` is dropped with a beep rather than showing
    /// something that cannot be typed into.
    public static func performWhenClear(_ action: @escaping @MainActor () -> Void) {
        guard isActive else {
            action()
            return
        }

        postEscape()
        waitUntilClear(deadline: Date().addingTimeInterval(dismissTimeout), action)
    }

    private static func waitUntilClear(
        deadline: Date,
        _ action: @escaping @MainActor () -> Void
    ) {
        DispatchQueue.main.asyncAfter(deadline: .now() + pollInterval) {
            MainActor.assumeIsolated {
                if !isActive {
                    action()
                } else if Date() < deadline {
                    waitUntilClear(deadline: deadline, action)
                } else {
                    NSSound.beep()
                }
            }
        }
    }

    private static func postEscape() {
        let source = CGEventSource(stateID: .hidSystemState)
        for keyDown in [true, false] {
            let event = CGEvent(
                keyboardEventSource: source,
                virtualKey: CGKeyCode(kVK_Escape),
                keyDown: keyDown
            )
            // The hotkey's modifiers are usually still held; a bare Escape
            // is what the Dock closes on.
            event?.flags = []
            event?.post(tap: .cghidEventTap)
        }
    }
}

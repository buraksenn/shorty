import AppKit

/// Which copy of Shorty this is. Local builds installed with
/// `build-app.sh --install` are Shorty Dev: their own bundle ID, so macOS
/// keeps a separate Accessibility approval for them, and a marked icon, so
/// they are not mistaken for the release. Both read the same config and
/// clipboard history; the installers quit one before starting the other.
enum ShortyChannel {
    static let devBundleIdentifier = "dev.shorty.Shorty.dev"
    static let releaseBundleIdentifier = "dev.shorty.Shorty"

    static var isDev: Bool {
        Bundle.main.bundleIdentifier == devBundleIdentifier
    }

    static var appName: String {
        isDev ? "Shorty Dev" : "Shorty"
    }

    /// The release app, for Dev's `Switch to Shorty`.
    static var releaseAppURL: URL? {
        NSWorkspace.shared.urlForApplication(withBundleIdentifier: releaseBundleIdentifier)
    }
}

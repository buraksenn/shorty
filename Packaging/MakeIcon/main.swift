// Draws the app icon: the menu bar cup, full and steaming, in white on a
// charcoal tile. Built and run by Packaging/make-icon.sh, together with
// Sources/Shorty/CupGlyph.swift, so the icon is the menu bar cup itself.
//
// With ASSETS_DIR it also writes the README's copies of the icon and of the
// menu bar cup on and off, so they change with the cup too.
//
// With --dev it draws Shorty Dev's icon instead: the same cup on an orange
// tile, so a local build is never mistaken for the release in the Dock,
// Finder or System Settings.
//
// Usage: make-icon [--dev] OUTPUT.icns [ASSETS_DIR]

import AppKit

var arguments = Array(CommandLine.arguments.dropFirst())
let dev = arguments.first == "--dev"
if dev {
    arguments.removeFirst()
}
guard (1...2).contains(arguments.count) else {
    fatalError("Usage: make-icon [--dev] OUTPUT.icns [ASSETS_DIR]")
}
let output = URL(fileURLWithPath: arguments[0])
let assets = arguments.count == 2 ? URL(fileURLWithPath: arguments[1]) : nil

let canvas: CGFloat = 1024

/// The macOS icon grid: an 824 point tile centred on the 1024 canvas, which
/// leaves the margin the system expects for the shadow.
let tile = NSRect(x: 100, y: 100, width: 824, height: 824)
let tileRadius: CGFloat = 185

let ink = NSColor(srgbRed: 250 / 255, green: 250 / 255, blue: 250 / 255, alpha: 1)
let charcoal = NSColor(srgbRed: 30 / 255, green: 30 / 255, blue: 32 / 255, alpha: 1)
let devOrange = NSColor(srgbRed: 217 / 255, green: 119 / 255, blue: 6 / 255, alpha: 1)
let tileColor = dev ? devOrange : charcoal

/// The cup on its own clear layer, since the glyph cuts its gaps out of what
/// is under it. Drawn lazily, so it renders at each bitmap's resolution.
let cup = NSImage(size: CupGlyph.designBounds.size, flipped: false) { rect in
    CupGlyph.draw(in: rect, filled: true, color: ink)
    return true
}

func drawTile() {
    let shape = NSBezierPath(roundedRect: tile, xRadius: tileRadius, yRadius: tileRadius)

    NSGraphicsContext.saveGraphicsState()
    let shadow = NSShadow()
    shadow.shadowColor = NSColor.black.withAlphaComponent(0.3)
    shadow.shadowOffset = NSSize(width: 0, height: -10)
    shadow.shadowBlurRadius = 24
    shadow.set()
    tileColor.setFill()
    shape.fill()
    NSGraphicsContext.restoreGraphicsState()
}

func render(pixels: Int) -> Data {
    guard let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: pixels,
        pixelsHigh: pixels,
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    ) else {
        fatalError("Could not allocate a \(pixels) pixel bitmap")
    }
    bitmap.size = NSSize(width: canvas, height: canvas)

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
    NSGraphicsContext.current?.imageInterpolation = .high

    drawTile()
    cup.draw(in: CupGlyph.designBounds)

    NSGraphicsContext.restoreGraphicsState()

    guard let png = bitmap.representation(using: .png, properties: [:]) else {
        fatalError("Could not encode a \(pixels) pixel PNG")
    }
    return png
}

let iconset = FileManager.default.temporaryDirectory
    .appendingPathComponent("Shorty-\(ProcessInfo.processInfo.processIdentifier).iconset")
try FileManager.default.createDirectory(at: iconset, withIntermediateDirectories: true)
defer { try? FileManager.default.removeItem(at: iconset) }

for size in [16, 32, 128, 256, 512] {
    try render(pixels: size).write(to: iconset.appendingPathComponent("icon_\(size)x\(size).png"))
    try render(pixels: size * 2).write(to: iconset.appendingPathComponent("icon_\(size)x\(size)@2x.png"))
}

let iconutil = Process()
iconutil.executableURL = URL(fileURLWithPath: "/usr/bin/iconutil")
iconutil.arguments = ["--convert", "icns", "--output", output.path, iconset.path]
try iconutil.run()
iconutil.waitUntilExit()
guard iconutil.terminationStatus == 0 else {
    fatalError("iconutil failed with status \(iconutil.terminationStatus)")
}

/// The menu bar cup, on or off, white on a dark rounded chip like a dark menu
/// bar, so it reads on both light and dark pages.
func renderMenuBarCup(filled: Bool) -> Data {
    let size = NSSize(width: 120, height: 88)
    let scale: CGFloat = 2
    guard let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: Int(size.width * scale),
        pixelsHigh: Int(size.height * scale),
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    ) else {
        fatalError("Could not allocate the menu bar cup bitmap")
    }
    bitmap.size = size

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
    NSGraphicsContext.current?.imageInterpolation = .high

    NSColor(srgbRed: 44 / 255, green: 44 / 255, blue: 46 / 255, alpha: 1).setFill()
    NSBezierPath(roundedRect: NSRect(origin: .zero, size: size), xRadius: 18, yRadius: 18).fill()

    let glyph = NSImage(size: CupGlyph.designBounds.size, flipped: false) { rect in
        CupGlyph.draw(in: rect, filled: filled, color: .white)
        return true
    }
    let height: CGFloat = 56
    let width = height * CupGlyph.aspectRatio
    glyph.draw(in: NSRect(x: (size.width - width) / 2, y: (size.height - height) / 2, width: width, height: height))

    NSGraphicsContext.restoreGraphicsState()

    guard let png = bitmap.representation(using: .png, properties: [:]) else {
        fatalError("Could not encode the menu bar cup PNG")
    }
    return png
}

/// Writes only when the bytes differ, so a build leaves unchanged files alone.
func writeIfChanged(_ data: Data, to url: URL) throws {
    if (try? Data(contentsOf: url)) == data {
        return
    }
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    try data.write(to: url)
}

if let assets {
    try writeIfChanged(render(pixels: 256), to: assets.appendingPathComponent("icon.png"))
    try writeIfChanged(renderMenuBarCup(filled: true), to: assets.appendingPathComponent("screenshots/cup-on.png"))
    try writeIfChanged(renderMenuBarCup(filled: false), to: assets.appendingPathComponent("screenshots/cup-off.png"))
}

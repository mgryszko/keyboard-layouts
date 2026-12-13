import AppKit

// Menu-bar icons for the § layouts: a filled rounded square with a letter and § cut out.
// Both glyphs are scaled to the same ink height, so ą, ñ and § look the same size in every icon.
// Usage: swiftc -O make-icons.swift -o make-icons && ./make-icons <repo root>

func equalPair(_ chars: [String], _ s: CGFloat, _ c: CGContext) {
    let inkHeight = s * 0.46
    let gap = s * 0.04
    let probeFont = NSFont.systemFont(ofSize: 100, weight: .bold)
    var lines: [(CTLine, CGRect)] = []
    for ch in chars {
        let probe = CTLineCreateWithAttributedString(NSAttributedString(string: ch, attributes: [.font: probeFont]))
        let probeBounds = CTLineGetImageBounds(probe, c)
        let font = NSFont.systemFont(ofSize: 100 * inkHeight / probeBounds.height, weight: .bold)
        let line = CTLineCreateWithAttributedString(
            NSAttributedString(string: ch, attributes: [.font: font, .foregroundColor: NSColor.black]))
        lines.append((line, CTLineGetImageBounds(line, c)))
    }
    let total = lines.map { $0.1.width }.reduce(0, +) + gap * CGFloat(lines.count - 1)
    var x = (s - total) / 2
    for (line, bounds) in lines {
        c.textPosition = CGPoint(x: x - bounds.minX, y: (s - bounds.height) / 2 - bounds.minY)
        CTLineDraw(line, c)
        x += bounds.width + gap
    }
}

func render(letter: String, px: Int) -> NSBitmapImageRep {
    let s = CGFloat(px)
    let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8, samplesPerPixel: 4,
        hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    let ctx = NSGraphicsContext(bitmapImageRep: bitmap)!
    NSGraphicsContext.current = ctx
    NSColor.black.setFill()
    NSBezierPath(
        roundedRect: NSRect(x: s * 0.04, y: s * 0.04, width: s * 0.92, height: s * 0.92),
        xRadius: s * 0.2, yRadius: s * 0.2
    ).fill()
    ctx.compositingOperation = .destinationOut
    equalPair([letter, "§"], s, ctx.cgContext)
    NSGraphicsContext.restoreGraphicsState()
    return bitmap
}

let sizes = [
    ("icon_16x16", 16), ("icon_16x16@2x", 32), ("icon_32x32", 32), ("icon_32x32@2x", 64),
    ("icon_128x128", 128), ("icon_128x128@2x", 256), ("icon_256x256", 256), ("icon_256x256@2x", 512),
]
let root = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "."
let fm = FileManager.default
for (letter, layout) in [("ą", "Polish Pro"), ("ñ", "Spanish Pro")] {
    let iconset = NSTemporaryDirectory() + "\(layout).iconset"
    try? fm.removeItem(atPath: iconset)
    try! fm.createDirectory(atPath: iconset, withIntermediateDirectories: true)
    for (name, px) in sizes {
        let png = render(letter: letter, px: px).representation(using: .png, properties: [:])!
        try! png.write(to: URL(fileURLWithPath: "\(iconset)/\(name).png"))
    }
    let icns = "\(root)/\(layout) Section.bundle/Contents/Resources/\(layout) §.icns"
    let task = Process()
    task.executableURL = URL(fileURLWithPath: "/usr/bin/iconutil")
    task.arguments = ["-c", "icns", iconset, "-o", icns]
    try! task.run()
    task.waitUntilExit()
    print(icns)
}

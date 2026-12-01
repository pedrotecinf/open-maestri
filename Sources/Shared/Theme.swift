import AppKit
import SwiftUI

/// App-wide adaptive palette. Every colour resolves against the current
/// NSAppearance, so the canvas and its floating chrome follow light/dark mode.
enum Theme {
    /// Builds an NSColor that picks `light` or `dark` from the drawing appearance.
    static func dynamic(light: NSColor, dark: NSColor) -> NSColor {
        NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua ? dark : light
        }
    }

    static func isDark(_ appearance: NSAppearance) -> Bool {
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
    }

    // MARK: Canvas

    static let canvasNS        = dynamic(light: .white,                    dark: NSColor(white: 0.11, alpha: 1))
    static let canvasSolidNS   = dynamic(light: NSColor(white: 0.98, alpha: 1), dark: NSColor(white: 0.13, alpha: 1))
    static let gridLineNS      = dynamic(light: NSColor(white: 0.90, alpha: 1), dark: NSColor(white: 0.20, alpha: 1))

    // MARK: Floating chrome (toolbars, popovers, capsules)

    static let surfaceNS       = dynamic(light: .white,                    dark: NSColor(white: 0.17, alpha: 1))
    static let surfaceBorderNS = dynamic(light: NSColor(white: 0.90, alpha: 1), dark: NSColor(white: 0.28, alpha: 1))
    static let dividerNS       = dynamic(light: NSColor(white: 0.88, alpha: 1), dark: NSColor(white: 0.30, alpha: 1))
    static let swatchBorderNS  = dynamic(light: NSColor(white: 0.80, alpha: 1), dark: NSColor(white: 0.40, alpha: 1))
    static let wellNS          = dynamic(light: NSColor(white: 0.96, alpha: 1), dark: NSColor(white: 0.14, alpha: 1))
    static let hoverFillNS     = dynamic(light: NSColor(white: 0, alpha: 0.06), dark: NSColor(white: 1, alpha: 0.08))

    // Icon / text tones, strongest to faintest.
    static let iconStrongNS    = dynamic(light: NSColor(white: 0.15, alpha: 1), dark: NSColor(white: 0.95, alpha: 1))
    static let iconNS          = dynamic(light: NSColor(white: 0.20, alpha: 1), dark: NSColor(white: 0.88, alpha: 1))
    static let iconMutedNS     = dynamic(light: NSColor(white: 0.33, alpha: 1), dark: NSColor(white: 0.75, alpha: 1))
    static let iconFaintNS     = dynamic(light: NSColor(white: 0.50, alpha: 1), dark: NSColor(white: 0.58, alpha: 1))
    static let iconFaintestNS  = dynamic(light: NSColor(white: 0.70, alpha: 1), dark: NSColor(white: 0.45, alpha: 1))

    // MARK: SwiftUI mirrors

    static let canvas        = Color(nsColor: canvasNS)
    static let surface       = Color(nsColor: surfaceNS)
    static let surfaceBorder = Color(nsColor: surfaceBorderNS)
    static let divider       = Color(nsColor: dividerNS)
    static let swatchBorder  = Color(nsColor: swatchBorderNS)
    static let well          = Color(nsColor: wellNS)
    static let hoverFill     = Color(nsColor: hoverFillNS)
    static let iconStrong    = Color(nsColor: iconStrongNS)
    static let icon          = Color(nsColor: iconNS)
    static let iconMuted     = Color(nsColor: iconMutedNS)
    static let iconFaint     = Color(nsColor: iconFaintNS)
    static let iconFaintest  = Color(nsColor: iconFaintestNS)
}

/// Applies the user's "Appearance" preference ("system" | "light" | "dark") to the whole app.
enum AppearanceManager {
    @MainActor
    static func apply(_ mode: String) {
        switch mode {
        case "light": NSApp.appearance = NSAppearance(named: .aqua)
        case "dark":  NSApp.appearance = NSAppearance(named: .darkAqua)
        default:      NSApp.appearance = nil   // follow macOS
        }
    }
}

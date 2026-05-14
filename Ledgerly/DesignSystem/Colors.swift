import SwiftUI

/// Adaptive color tokens — dark-mode-first with vibrant accent hints.
extension Color {
    static let ld = LDColors()
}

struct LDColors {
    /// Deep dark background (main canvas)
    let background = Color(light: .init(red: 0.96, green: 0.96, blue: 0.98),
                           dark:  .init(red: 0.07, green: 0.07, blue: 0.09))

    /// Card / elevated surface
    let surface = Color(light: .white,
                        dark:  .init(red: 0.12, green: 0.12, blue: 0.14))

    /// Secondary surface (nested card or grouped row)
    let surface2 = Color(light: .init(red: 0.94, green: 0.94, blue: 0.96),
                         dark:  .init(red: 0.17, green: 0.17, blue: 0.19))

    /// Vibrant accent for CTAs and highlights
    let accent = Color(light: .init(red: 0.25, green: 0.48, blue: 1.0),
                       dark:  .init(red: 0.40, green: 0.62, blue: 1.0))

    /// Primary readable text
    let textPrimary = Color(light: .init(red: 0.08, green: 0.08, blue: 0.10),
                            dark:  .init(white: 0.95))

    /// Muted / secondary text
    let textMuted = Color(light: .init(white: 0.45),
                          dark:  .init(white: 0.55))
}

// MARK: - Light / Dark initializer helper

private extension Color {
    init(light: Color.Resolved, dark: Color.Resolved) {
        self.init { traits in
            traits.colorScheme == .dark ? Color(dark) : Color(light)
        }
    }
}

import SwiftUI

/// Dynamic Type font helpers — no fixed `size:` values.
extension Font {
    static let ld = LDFonts()
}

struct LDFonts {
    let largeTitle: Font = .system(.largeTitle, design: .rounded, weight: .bold)
    let title: Font      = .system(.title2, design: .rounded, weight: .semibold)
    let headline: Font   = .system(.headline, design: .rounded, weight: .semibold)
    let body: Font       = .system(.body, design: .default)
    let caption: Font    = .system(.caption, design: .default, weight: .medium)

    /// Tabular monospaced for monetary amounts — digits align vertically in lists.
    let amount: Font     = .system(.body, design: .monospaced, weight: .semibold)

    /// Large display amount (e.g. net balance hero number).
    let amountLarge: Font = .system(.largeTitle, design: .monospaced, weight: .bold)
}

import SwiftUI

/// Versatile Bento-grid card with optional icon and title.
/// Uses a @ViewBuilder slot for arbitrary content.
struct BentoCard<Content: View>: View {
    let title: String
    var icon: String?
    var accentColor: Color = .ld.accent

    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 6) {
                if let icon {
                    Image(systemName: icon)
                        .foregroundStyle(accentColor)
                        .font(.ld.caption)
                }
                Text(title)
                    .font(.ld.caption)
                    .foregroundStyle(Color.ld.textMuted)
            }

            content()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.ld.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
    }
}

#Preview {
    BentoCard(title: "Net Balance", icon: "dollarsign.circle.fill") {
        Text("$2,450.00")
            .font(.ld.amountLarge)
    }
    .padding()
    .background(Color.ld.background)
}

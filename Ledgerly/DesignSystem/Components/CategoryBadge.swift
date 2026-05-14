import SwiftUI

/// Compact pill badge showing a category's icon and name with its associated color.
struct CategoryBadge: View {
    let category: Category

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: category.iconName)
                .font(.ld.caption)
            Text(category.displayName)
                .font(.ld.caption)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .foregroundStyle(category.color)
        .background(category.color.opacity(0.15), in: Capsule())
    }
}

#Preview {
    HStack {
        CategoryBadge(category: .food)
        CategoryBadge(category: .income)
        CategoryBadge(category: .transport)
    }
    .padding()
    .background(Color.ld.background)
}

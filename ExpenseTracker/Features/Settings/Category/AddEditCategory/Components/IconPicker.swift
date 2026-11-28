import SwiftUI

struct IconPicker: View {
    @Binding var selection: String
    var originalIcon: String?

    private static let icons = [
        "basket", "cup.and.saucer", "bag", "car", "house", "heart",
        "gamecontroller", "iphone", "gift", "airplane", "book", "dumbbell",
        "pawprint", "tshirt", "banknote", "briefcase", "chart.bar", "tag"
    ]

    private var options: [String] {
        var icons = Self.icons
        if let originalIcon, !icons.contains(originalIcon) {
            let outline = originalIcon.replacingOccurrences(of: ".fill", with: "")
            icons[icons.firstIndex(of: outline) ?? icons.index(before: icons.endIndex)] = originalIcon
        }
        return icons
    }

    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: DS.Spacing.sm), count: DS.AccountForm.paletteColumns), spacing: DS.Spacing.sm) {
            ForEach(options, id: \.self) { icon in
                let selected = icon == selection
                Button { selection = icon } label: {
                    Image(systemName: icon)
                        .dsIcon(DS.Size.iconL, weight: .semibold)
                        .frame(maxWidth: .infinity)
                        .frame(height: DS.CategoryForm.iconCellHeight)
                }
                .buttonStyle(OutlineClickStyle(
                    shape: .bordered(radius: DS.CategoryForm.iconCellRadius),
                    fill: selected ? DS.Color.accent : DS.Color.surface,
                    foreground: selected ? DS.Color.onAccent : DS.Color.ink
                ))
                .accessibilityLabel(AppString.categoryIconName(icon))
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(AppString.selectIcon)
    }
}

#if DEBUG
#Preview("Светлая") { IconPicker(selection: .constant("basket")).padding(DS.Spacing.xl).background(DS.Color.bg) }
#Preview("Тёмная") {
    IconPicker(selection: .constant("cup.and.saucer")).padding(DS.Spacing.xl).background(DS.Color.bg).preferredColorScheme(.dark)
}
#endif

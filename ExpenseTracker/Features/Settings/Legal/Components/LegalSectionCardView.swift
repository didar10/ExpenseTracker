//
//  LegalSectionCardView.swift
//  ExpenseTracker
//
//  Created by Didar on 22.08.2026.
//

import SwiftUI

/// Карточка одного раздела правового документа с порядковым номером
struct LegalSectionCardView: View {

    // MARK: - Properties

    let number: Int
    let color: DS.CategoryColor
    let title: String
    let content: String

    // MARK: - Body

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.Spacing.smPlus) {
                HStack(spacing: DS.Spacing.md) {
                    numberTile

                    Text(title)
                        .font(DS.Font.bodyBold)
                        .foregroundStyle(DS.Color.ink)
                        .accessibilityAddTraits(.isHeader)
                }

                // Внутри разделов есть адреса поддержки — их должно быть можно скопировать
                Text(content)
                    .font(DS.Font.bodySmall)
                    .foregroundStyle(DS.Color.ink2)
                    .fixedSize(horizontal: false, vertical: true)
                    .textSelection(.enabled)
            }
        }
    }

    // MARK: - Subviews

    private var numberTile: some View {
        let size = CategoryTile.Size.medium

        return Text(number.formatted())
            .font(DS.Font.money)
            .foregroundStyle(color.foreground)
            .frame(width: size.side, height: size.side)
            .background(color.color, in: RoundedRectangle(cornerRadius: size.radius))
            .brutalBorder(radius: size.radius)
            .accessibilityHidden(true)
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") {
    LegalSectionCardView(
        number: 1,
        color: .purple,
        title: AppString.privacySection1Title,
        content: AppString.privacySection1Content
    )
    .padding(DS.Spacing.xl)
    .background(DS.Color.bg)
}

#Preview("Тёмная") {
    LegalSectionCardView(
        number: 2,
        color: .yellow,
        title: AppString.termsSection1Title,
        content: AppString.termsSection1Content
    )
    .padding(DS.Spacing.xl)
    .background(DS.Color.bg)
    .preferredColorScheme(.dark)
}
#endif

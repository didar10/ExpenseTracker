//
//  LegalIntroCardView.swift
//  ExpenseTracker
//
//  Created by Didar on 22.08.2026.
//

import SwiftUI

/// Вводная карточка правового документа: плитка, название, дата обновления и вступление
struct LegalIntroCardView: View {

    // MARK: - Properties

    let document: LegalDocument

    // MARK: - Body

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.Spacing.md) {
                HStack(spacing: DS.Spacing.md) {
                    CategoryTile(icon: document.icon, color: document.color, size: .large)
                        .accessibilityHidden(true)

                    VStack(alignment: .leading, spacing: DS.Spacing.xxs) {
                        Text(document.title)
                            .font(DS.Font.bodyBold)
                            .foregroundStyle(DS.Color.ink)
                            .accessibilityAddTraits(.isHeader)
                        Text(document.updatedAt)
                            .font(DS.Font.caption)
                            .foregroundStyle(DS.Color.ink2)
                    }
                }

                if let intro = document.intro {
                    Text(intro)
                        .font(DS.Font.bodySmall)
                        .foregroundStyle(DS.Color.ink2)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") {
    LegalIntroCardView(document: .termsOfService)
        .padding(DS.Spacing.xl)
        .background(DS.Color.bg)
}

#Preview("Тёмная") {
    LegalIntroCardView(document: .privacyPolicy)
        .padding(DS.Spacing.xl)
        .background(DS.Color.bg)
        .preferredColorScheme(.dark)
}
#endif

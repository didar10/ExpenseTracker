//
//  DashedActionRow.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Пунктирная строка-приглашение: «+ Бюджет на категорию · не распределено 65 000 ₸».
/// Прозрачная, без тени — это не главное действие экрана
struct DashedActionRow: View {

    // MARK: - Properties

    var icon: Image = DS.Icon.plus
    let title: String
    var subtitle: String?
    let action: () -> Void

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.md) {
                icon
                    .dsIcon(DS.Size.iconM, weight: .bold)
                    .frame(width: DS.DashedRow.tileSide, height: DS.DashedRow.tileSide)
                    .background(DS.Color.bg, in: RoundedRectangle(cornerRadius: DS.DashedRow.tileRadius))
                    .overlay {
                        RoundedRectangle(cornerRadius: DS.DashedRow.tileRadius)
                            .strokeBorder(DS.Color.ink, style: dashedStroke)
                    }
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: .zero) {
                    Text(title)
                        .font(DS.Font.control)
                        .foregroundStyle(DS.Color.ink)

                    if let subtitle {
                        Text(subtitle)
                            .font(DS.Font.moneySmall)
                            .foregroundStyle(DS.Color.ink2)
                    }
                }
                .lineLimit(1)
                .minimumScaleFactor(DS.DashedRow.minimumScale)
                .frame(maxWidth: .infinity, alignment: .leading)

                DS.Icon.chevronRight
                    .dsIcon(DS.Size.iconS, weight: .bold)
                    .foregroundStyle(DS.Color.ink)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, DS.DashedRow.horizontalPadding)
            .frame(minHeight: DS.DashedRow.height)
            .contentShape(RoundedRectangle(cornerRadius: DS.Radius.card))
            .overlay {
                RoundedRectangle(cornerRadius: DS.Radius.card)
                    .strokeBorder(DS.Color.ink, style: dashedStroke)
            }
        }
        // Пунктир рисует строка, щелчок кладет поверх заливку и сплошную обводку 2.5 pt
        .buttonStyle(OutlineClickStyle(shape: .segment(radius: DS.Radius.card), fill: .clear))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }

    // MARK: - Private

    private var dashedStroke: StrokeStyle {
        StrokeStyle(lineWidth: DS.Stroke.regular, dash: DS.Stroke.dash)
    }
}

// MARK: - Previews

#if DEBUG
private struct DashedActionRowGallery: View {

    var body: some View {
        DSPreviewGallery {
            DSPreviewCase("Не распределено") {
                DashedActionRow(title: AppString.budgetsAddCategoryBudget, subtitle: AppString.budgetsUnallocated(MoneyFormat.money(65_000))) {}
            }
            DSPreviewCase("Без лимита") {
                DashedActionRow(title: AppString.budgetsAddCategoryBudget) {}
            }
            DSPreviewCase("Лимит не задан") {
                DashedActionRow(icon: AppImage.limitTarget, title: AppString.budgetsLimitPromptTitle, subtitle: AppString.budgetsLimitPromptHint) {}
            }
        }
    }
}

#Preview("Светлая") {
    DashedActionRowGallery()
}

#Preview("Темная") {
    DashedActionRowGallery()
        .preferredColorScheme(.dark)
}
#endif

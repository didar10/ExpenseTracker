//
//  FAQItemView.swift
//  ExpenseTracker
//
//  Created by Didar on 27.01.2026.
//

import SwiftUI

/// Вопрос из справки: карточка раскрывается по нажатию в любом месте строки вопроса
struct FAQItemView: View {

    // MARK: - Properties

    let item: FAQItem
    let isExpanded: Bool
    let onTap: () -> Void

    // MARK: - Body

    var body: some View {
        Card(padding: nil) {
            VStack(alignment: .leading, spacing: .zero) {
                Button(action: onTap) {
                    question
                }
                .buttonStyle(.outlineClickSegment)
                .accessibilityHint(isExpanded ? AppString.collapseAnswer : AppString.expandAnswer)
                .accessibilityAddTraits(isExpanded ? .isSelected : [])

                if isExpanded {
                    ListDivider()

                    Text(item.answer)
                        .font(DS.Font.bodySmall)
                        .foregroundStyle(DS.Color.ink2)
                        .fixedSize(horizontal: false, vertical: true)
                        .textSelection(.enabled)
                        .padding(.horizontal, DS.Spacing.lg)
                        .padding(.vertical, DS.Spacing.md)
                }
            }
        }
    }
}

// MARK: - Subviews

private extension FAQItemView {

    var question: some View {
        HStack(spacing: DS.Spacing.md) {
            Text(item.question)
                .font(DS.Font.bodyBold)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)

            // Одна и та же стрелка поворачивается, а не подменяется:
            // раскрытие читается как продолжение нажатия
            DS.Icon.chevronDown
                .dsIcon(DS.Size.iconS, weight: .bold)
                .rotationEffect(.degrees(isExpanded ? DS.InfoScreens.expandedChevronDegrees : .zero))
                .accessibilityHidden(true)
        }
        .padding(.horizontal, DS.Spacing.lg)
        .padding(.vertical, DS.Spacing.md)
        .frame(minHeight: DS.Settings.rowHeight)
        .contentShape(Rectangle())
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") { faqPreview }
#Preview("Тёмная") { faqPreview.preferredColorScheme(.dark) }

@MainActor
private var faqPreview: some View {
    VStack(spacing: DS.Spacing.smPlus) {
        FAQItemView(item: FAQItem.all[0], isExpanded: false) {}
        FAQItemView(item: FAQItem.all[1], isExpanded: true) {}
    }
    .padding(DS.Spacing.xl)
    .background(DS.Color.bg)
}
#endif

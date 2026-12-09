//
//  BudgetsEmptyState.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Ни лимита, ни бюджетов: пунктирная карточка с мишенью и двумя действиями,
/// под ней — три шага «Как это работает»
struct BudgetsEmptyState: View {

    // MARK: - Types

    struct Step: Identifiable {
        let number: Int
        let title: String
        let subtitle: String

        var id: Int { number }
    }

    // MARK: - Properties

    let onSetLimit: () -> Void
    let onAddBudget: () -> Void

    private let steps = [
        Step(number: 1, title: AppString.budgetsStepLimitTitle, subtitle: AppString.budgetsStepLimitSubtitle),
        Step(number: 2, title: AppString.budgetsStepCategoriesTitle, subtitle: AppString.budgetsStepCategoriesSubtitle),
        Step(number: 3, title: AppString.budgetsStepHintsTitle, subtitle: AppString.budgetsStepHintsSubtitle)
    ]

    // MARK: - Body

    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            promptCard

            Text(AppString.budgetsHowItWorks)
                .dsLabel()
                .padding(.horizontal, DS.BudgetsEmpty.sectionInset)
                .padding(.top, DS.BudgetsEmpty.sectionTop)
                .padding(.bottom, DS.Spacing.sm)
                .accessibilityAddTraits(.isHeader)

            stepsList
        }
    }
}

// MARK: - Subviews

private extension BudgetsEmptyState {

    var promptCard: some View {
        VStack(spacing: .zero) {
            AppImage.limitTarget
                .dsIcon(DS.BudgetsEmpty.iconSize, weight: .semibold)
                .foregroundStyle(DS.Color.onAccent)
                .frame(width: DS.BudgetsEmpty.iconFrame, height: DS.BudgetsEmpty.iconFrame)
                .background(DS.Color.accent, in: RoundedRectangle(cornerRadius: DS.Radius.tile))
                .brutalBorder(radius: DS.Radius.tile)
                .accessibilityHidden(true)

            Text(AppString.budgetsEmptyTitle)
                .font(DS.Font.sheetTitle)
                .foregroundStyle(DS.Color.ink)
                .padding(.top, DS.Spacing.lg)
                .accessibilityAddTraits(.isHeader)

            Text(AppString.budgetsEmptyHint)
                .font(DS.Font.bodySmall)
                .foregroundStyle(DS.Color.ink2)
                .frame(maxWidth: DS.BudgetsEmpty.hintWidth)
                .padding(.top, DS.BudgetsEmpty.hintTop)

            PrimaryButton(title: AppString.budgetsSetMonthlyLimit, icon: DS.Icon.plus, action: onSetLimit)
                .padding(.top, DS.BudgetsEmpty.buttonTop)

            Button(action: onAddBudget) {
                Text(AppString.budgetsAddCategoryBudget)
                    .font(DS.Font.buttonSmall)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, minHeight: DS.Size.menuRow)
            }
            .buttonStyle(.outlineClick)
            .padding(.top, DS.BudgetsEmpty.buttonSpacing)
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.vertical, DS.BudgetsEmpty.cardVerticalPadding)
        .padding(.horizontal, DS.BudgetsEmpty.cardHorizontalPadding)
        .background {
            HatchPattern(stripeWidth: HatchPattern.Metrics.wideStripeWidth)
                .opacity(DS.BudgetsEmpty.hatchOpacity)
        }
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.card))
        .overlay {
            RoundedRectangle(cornerRadius: DS.Radius.card)
                .strokeBorder(DS.Color.ink, style: StrokeStyle(lineWidth: DS.Stroke.regular, dash: DS.Stroke.dash))
        }
    }

    var stepsList: some View {
        Card(padding: nil) {
            VStack(spacing: .zero) {
                ForEach(steps) { step in
                    if step.number > 1 {
                        ListDivider()
                    }

                    stepRow(step)
                }
            }
        }
    }

    func stepRow(_ step: Step) -> some View {
        HStack(spacing: DS.Spacing.md) {
            Text(step.number, format: .number)
                .font(DS.Font.money)
                .foregroundStyle(DS.Color.onAccent)
                .frame(width: DS.BudgetsEmpty.numberSide, height: DS.BudgetsEmpty.numberSide)
                .background(DS.Color.accent, in: RoundedRectangle(cornerRadius: DS.BudgetsEmpty.numberRadius))
                .brutalBorder(radius: DS.BudgetsEmpty.numberRadius)

            VStack(alignment: .leading, spacing: DS.BudgetsEmpty.stepTextSpacing) {
                Text(step.title)
                    .font(DS.Font.bodyBold)
                    .foregroundStyle(DS.Color.ink)

                Text(step.subtitle)
                    .font(DS.Font.caption)
                    .foregroundStyle(DS.Color.ink2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, DS.Spacing.sm)
        .padding(.leading, DS.Spacing.md)
        .padding(.trailing, DS.BudgetsEmpty.rowTrailing)
        .frame(minHeight: DS.BudgetsEmpty.rowHeight)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") {
    ScrollView {
        BudgetsEmptyState(onSetLimit: {}, onAddBudget: {})
            .padding(.horizontal, DS.Spacing.xl)
    }
    .background(DS.Color.bg)
}

#Preview("Темная") {
    ScrollView {
        BudgetsEmptyState(onSetLimit: {}, onAddBudget: {})
            .padding(.horizontal, DS.Spacing.xl)
    }
    .background(DS.Color.bg)
    .preferredColorScheme(.dark)
}
#endif

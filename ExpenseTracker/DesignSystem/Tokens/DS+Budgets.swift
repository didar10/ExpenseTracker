//
//  DS+Budgets.swift
//  ExpenseTracker
//
//  Created by Didar on 28.11.2026.
//

import SwiftUI

extension DS {

    /// Размеры `MonthlyLimitView`
    enum MonthlyLimit {
        /// Размеры из `Design/html/MonthlyLimit.html`
        static let descriptionBottom = DS.Spacing.mdPlus
        static let buttonSpacing = DS.Spacing.smPlus
        static let amountMinimumScale: CGFloat = 0.5
    }

    /// Размеры `DashedActionRow`
    enum DashedRow {
        /// Размеры из `Design/html/Budgets.html` (.dashed)
        static let height: CGFloat = 54
        static let horizontalPadding = DS.Spacing.mdPlus
        static let tileSide = CategoryTile.Size.medium.side
        static let tileRadius = CategoryTile.Size.medium.radius
        static let minimumScale: CGFloat = 0.8
    }

    /// Размеры `CategoryBudgetRow`
    enum BudgetRow {
        /// Размеры из `Design/html/Budgets.html` (.li, .st)
        static let horizontalPadding = DS.Spacing.mdPlus
        static let badgeHeight: CGFloat = 24
        static let badgeRadius: CGFloat = 7
        static let amountMinimumScale: CGFloat = 0.8
    }

    /// Размеры `MonthlyLimitCard`
    enum LimitCard {
        /// Размеры из `Design/html/Budgets.html`
        static let pillHeight: CGFloat = 30
        static let pillPadding = DS.Spacing.smPlus
        static let amountMinimumScale: CGFloat = 0.6
        static let barHeight: CGFloat = 22
        static let barRadius: CGFloat = 8
        static let plaquePadding = DS.Spacing.smPlus
        static let plaqueRadius: CGFloat = 10
    }

    /// Размеры `BudgetsEmptyState`
    enum BudgetsEmpty {
        /// Размеры из `Design/html/BudgetsEmpty.html`
        static let cardVerticalPadding = DS.Spacing.xxlPlus
        static let cardHorizontalPadding = DS.Spacing.lgPlus
        /// Штриховка фона вдвое бледнее штриховки остатка: rgba(17,17,17,.04) против .08
        static let hatchOpacity: Double = 0.5
        static let iconFrame: CGFloat = 64
        static let iconSize: CGFloat = 30
        static let hintTop = DS.Spacing.xsPlus
        static let hintWidth: CGFloat = 270
        static let buttonTop = DS.Spacing.lgPlus
        static let buttonSpacing = DS.Spacing.smPlus
        static let sectionTop = DS.Spacing.xlPlus
        static let sectionInset = DS.Spacing.xxs
        static let numberSide = CategoryTile.Size.medium.side
        static let numberRadius = CategoryTile.Size.medium.radius
        static let stepTextSpacing = DS.Spacing.xxs
        static let rowTrailing = DS.Spacing.mdPlus
        static let rowHeight = DS.Size.listRow
    }

    /// Размеры `BudgetsView`
    enum Budgets {
        /// Размеры из `Design/html/Budgets.html` и `BudgetsEmpty.html`
        static let titleHeight: CGFloat = 48
        static let selectorTop = DS.Spacing.smPlus
        static let emptyTop = DS.Spacing.lgPlus
        static let sectionTop = DS.Spacing.xlPlus
        static let sectionInset = DS.Spacing.xxs
        static let addRowTop = DS.Spacing.smPlus
        static let minimumScale: CGFloat = 0.8
    }

    /// Размеры `BudgetOptionsView`
    enum BudgetOptions {
        /// Размеры из `Design/html/AddBudget.html` (.li: min-height 46, padding 4 12)
        static let rowHeight: CGFloat = 46
        static let chipPadding = DS.Spacing.smPlus
        static let chipMinimumScale: CGFloat = 0.75
    }

    /// Размеры `AddBudgetView`
    enum AddBudget {
        /// Размеры из `Design/html/AddBudget.html`
        static let amountTop = DS.Spacing.smPlus
        static let optionsTop = DS.Spacing.smPlus
        static let hintBottom = DS.Spacing.xsPlus
        static let amountMinimumScale: CGFloat = 0.5
        /// Ниже этой высоты листа (iPhone SE, mini) — компактная раскладка: полной нужно ≈735 pt
        static let compactHeight: CGFloat = 730
    }
}

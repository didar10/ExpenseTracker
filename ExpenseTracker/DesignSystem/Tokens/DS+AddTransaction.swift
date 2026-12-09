//
//  DS+AddTransaction.swift
//  ExpenseTracker
//
//  Created by Didar on 28.11.2026.
//

import SwiftUI

extension DS {

    /// Размеры `NoteField`
    enum NoteField {
        /// Размеры из `Design/html/AddTransaction.html` (.note)
        static let horizontalPadding = DS.Spacing.mdPlus
    }

    /// Размеры `CategoryListSheetContent`
    enum CategoryListSheet {
        /// Размеры из `Design/html/CategoryCarousel-06.html` (.srch, .r, .tl)
        static let searchHeight: CGFloat = 46
        static let searchSpacing = DS.Spacing.smPlus
        static let rowHeight: CGFloat = 54
        static let rowLeading = DS.Spacing.smPlus
        static let rowTrailing = DS.Spacing.mdPlus
        static let tile = CategoryTile.Size.medium.side
        static let tileRadius = CategoryTile.Size.medium.radius
        static let emptyPadding = DS.Spacing.xxxl
    }

    /// Размеры `TransferAccountsCard`
    enum TransferCard {
        /// Размеры из `Design/html/AddTransferFilled.html` (.tr, .ar, .k, .cd, .swap)
        static let rowHeight: CGFloat = 62
        static let leadingPadding = DS.Spacing.smPlus
        static let labelWidth: CGFloat = 52
        static let labelMinimumScale: CGFloat = 0.8
        static let chipWidth: CGFloat = 40
        static let chipHeight: CGFloat = 28
        static let chipRadius: CGFloat = 7
        static let balanceMinimumScale: CGFloat = 0.8
        static let swapSize: CGFloat = 36
        static let swapRadius: CGFloat = 10
        static let swapInset = DS.Spacing.md
        /// Отступ текста справа: ⇄ 36 + зазор 8 (.t padding-right 44) + отступ строки 12
        static let swapReserve: CGFloat = 56
    }

    /// Размеры `AmountHeaderView`
    enum AmountHeader {
        /// Размеры из `Design/html/AddTransaction.html` (.expr, .amt, .err)
        static let expressionHeight: CGFloat = 22
        static let amountHeight: CGFloat = 56
        static let compactAmountHeight: CGFloat = 48
        static let errorHeight: CGFloat = 16
        static let minimumScale: CGFloat = 0.6
        /// ₸ после суммы — `.amt span` (margin-left 8)
        static let signSpacing = DS.Spacing.sm
        static let cursorGap = DS.Spacing.xs
        /// Курсор в долях кегля: по ширине — узкая цифра, по высоте — высота цифр Unbounded
        static let cursorWidthRatio: CGFloat = 0.4
        static let cursorHeightRatio: CGFloat = 0.72
    }

    /// Размеры `DatePickerSheetContent`
    enum DatePickerSheet {
        /// Размеры из `Design/html/DatePicker.html` (.qd, .cal, .cg, .trow)
        static let columns = Array(repeating: GridItem(.flexible(), spacing: DS.Spacing.xs), count: 7)
        static let cardPadding = DS.Spacing.smPlus
        static let monthButton: CGFloat = 36
        static let weekdayHeight: CGFloat = 20
        static let dayHeight: CGFloat = 40
        static let dayRadius: CGFloat = 10
        static let timeRowHeight: CGFloat = 48
        static let timeLeading = DS.Spacing.mdPlus
        static let timeSpacing = DS.Spacing.xsPlus
        static let timeWidth: CGFloat = 56
        static let stepButton: CGFloat = 34
        static let stepRadius: CGFloat = 9
        static let doneTop = DS.Spacing.mdPlus
        static let minimumScale: CGFloat = 0.8
    }

    /// Размеры `AccountPickerSheetContent`
    enum AccountPickerSheet {
        /// Размеры из `Design/html/AccountPicker.html` (.acc, .cd, .chk)
        static let cardWidth = DS.AccountList.iconWidth
        static let cardHeight = DS.AccountList.iconHeight
        static let cardRadius = DS.AccountList.iconRadius
        static let check: CGFloat = 26
        static let leadingPadding = DS.Spacing.smPlus
        static let trailingPadding = DS.Spacing.mdPlus
        static let newAccountHeight: CGFloat = 46
        /// `AddTransferPickTo.html` (.acc[disabled], .acc .tag)
        static let disabledOpacity: CGFloat = 0.45
        static let tagHorizontalPadding = DS.Spacing.xsPlus
        static let tagVerticalPadding: CGFloat = 3
        static let tagRadius: CGFloat = 6
    }

    /// Размеры `AddTransactionView`
    enum AddTransaction {
        /// Размеры из `Design/html/AddTransaction.html` (.sheet, .seg, .note, .cta)
        static let topPadding = DS.Spacing.smPlus
        static let headerSpacing = DS.Spacing.smPlus
        static let noteTop = DS.Spacing.smPlus
        static let saveTop = DS.Spacing.smPlus
        static let pillMinimumScale: CGFloat = 0.8
        /// Ниже этой высоты листа экран целиком не помещается в обычных размерах
        static let compactHeight: CGFloat = 700
    }
}

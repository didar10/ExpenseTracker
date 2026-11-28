//
//  DS+Dashboard.swift
//  ExpenseTracker
//
//  Created by Didar on 28.11.2026.
//

import SwiftUI

extension DS {

    /// Размеры `DashboardView`
    enum Dashboard {
        /// Размеры из `Design/html/Main.html` и `MainEmpty.html`
        static let balanceTop = DS.Spacing.xlPlus
        static let promptTop = DS.Spacing.lgPlus
        static let emptyTop: CGFloat = 56
    }

    /// Размеры `DashboardEmptyState`
    enum DashboardEmpty {
        /// Размеры из `Design/html/MainEmpty.html`
        static let frame: CGFloat = 72
        static let frameRadius: CGFloat = 18
        static let hintTop = DS.Spacing.xsPlus
        static let hintWidth = DS.Size.hintWidth
    }

    /// Размеры `DailyAllowanceCard`
    enum DailyAllowance {
        /// Размеры из `Design/html/Main.html` (карточка лимита) и `MainEmpty.html` (.dashed)
        static let amountTop = DS.Spacing.xsPlus
        static let amountSpacing = DS.Spacing.smPlus
        static let promptIcon: CGFloat = 40
        static let promptIconRadius: CGFloat = 9
        static let promptTextSpacing = DS.Spacing.xxs
        static let minimumScale: CGFloat = 0.6
    }

    /// Размеры `DashboardCompactHeader`
    enum CompactHeader {
        /// Размеры из `Design/html/MainScrolled.html`
        static let topPadding = DS.Spacing.xsPlus
        static let bottomPadding = DS.Spacing.smPlus
        static let minimumScale: CGFloat = 0.6
    }

    /// Размеры `DashboardBalanceView`
    enum Balance {
        /// Размеры из `Design/html/Main.html` (баланс, .box доходов и расходов)
        static let balanceTop = DS.Spacing.xxs
        static let flowSpacing = DS.Spacing.smPlus
        static let flowVertical = DS.Spacing.smPlus
        static let minimumScale: CGFloat = 0.5
    }

    /// Размеры `TransactionDaySection`
    enum DaySection {
        /// Размеры из `Design/html/Main.html` (.dayh)
        static let headerTop = DS.Spacing.xlPlus
        static let headerInset = DS.Spacing.xxs
    }
}

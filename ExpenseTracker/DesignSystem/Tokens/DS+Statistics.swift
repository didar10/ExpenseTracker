//
//  DS+Statistics.swift
//  ExpenseTracker
//
//  Created by Didar on 28.11.2026.
//

import SwiftUI

extension DS {

    /// Размеры `CategoryDonutChart`
    enum DonutChart {
        /// Размеры из `Design/html/Statistics.html` и `StatisticsEmpty.html`
        static let diameter: CGFloat = 300
        static let emptyDiameter: CGFloat = 292
        static let innerRatio: CGFloat = 0.62
        static let labelSpacing = DS.Spacing.xs
        static let minimumScale: CGFloat = 0.5
        static let stripeWidth: CGFloat = 6
        /// √2: ширина полосы под 45° в проекции на горизонталь
        static let diagonalFactor: CGFloat = 2.squareRoot()
    }

    /// Размеры `CategoryBreakdownList`
    enum Breakdown {
        /// Размеры из `Design/html/Statistics.html` (.sec, .li, .prog)
        static let headerTop = DS.Spacing.xlPlus
        static let headerInset = DS.Spacing.xxs
        static let rowHeight = DS.Size.listRow
        static let trailingPadding = DS.Spacing.mdPlus
        static let barTop = DS.Spacing.xsPlus
    }

    /// Размеры `StatisticsView`
    enum Statistics {
        /// Размеры из `Design/html/Statistics.html` и `StatisticsEmpty.html`
        static let titleHeight: CGFloat = 48
        static let rowSpacing = DS.Spacing.smPlus
        static let chartTop = DS.Spacing.lgPlus
        static let emptyTitleTop = DS.Spacing.xlPlus
        static let hintTop = DS.Spacing.xsPlus
        static let hintWidth = DS.Size.hintWidth
    }
}

//
//  DashboardCompactHeader.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Шапка, которая закрепляется сверху при прокрутке: «Все счета · Ноябрь», баланс
/// и период без стрелок. Снизу — обводка, отделяющая ленту
struct DashboardCompactHeader<PeriodControl: View>: View {

    // MARK: - Properties

    let title: String
    let balance: Decimal
    @ViewBuilder let periodControl: PeriodControl

    // MARK: - Body

    var body: some View {
        HStack(spacing: DS.Spacing.md) {
            VStack(alignment: .leading, spacing: .zero) {
                Text(title)
                    .dsLabel(font: DS.Font.labelSmall)
                    .lineLimit(1)

                Text(MoneyFormat.money(balance))
                    .font(DS.Font.amountS)
                    .foregroundStyle(DS.Color.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(DS.CompactHeader.minimumScale)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)

            periodControl
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.top, DS.CompactHeader.topPadding)
        .padding(.bottom, DS.CompactHeader.bottomPadding)
        .background(DS.Color.bg.ignoresSafeArea(edges: .top))
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(DS.Color.ink)
                .frame(height: DS.Stroke.regular)
        }
    }
}

// MARK: - Previews

#if DEBUG
private struct DashboardCompactHeaderPreview: View {

    var body: some View {
        VStack(spacing: DS.Spacing.xl) {
            DashboardCompactHeader(title: AppString.allAccounts + AppString.titleSeparator + "Ноябрь", balance: 975_050) {
                PeriodMenuSelector(filter: .preview(.month), allowsArrows: false, onSelect: { _ in }, onPrevious: {}, onNext: {})
            }

            DashboardCompactHeader(title: "Kaspi Gold" + AppString.titleSeparator + "Все время", balance: 0) {
                PeriodMenuSelector(filter: .preview(.allTime), allowsArrows: false, onSelect: { _ in }, onPrevious: {}, onNext: {})
            }

            Spacer()
        }
        .background(DS.Color.bg)
    }
}

#Preview("Светлая") {
    DashboardCompactHeaderPreview()
}

#Preview("Темная") {
    DashboardCompactHeaderPreview()
        .preferredColorScheme(.dark)
}
#endif

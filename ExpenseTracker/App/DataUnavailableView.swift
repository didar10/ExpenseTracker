//
//  DataUnavailableView.swift
//  ExpenseTracker
//
//  Created by Didar on 26.10.2026.
//

import SwiftUI

/// Экран вместо приложения, если базу не удалось открыть.
/// Пустое состояние в стиле «Нет счетов»: плитка, заголовок и пояснение по центру
struct DataUnavailableView: View {

    // MARK: - Body

    var body: some View {
        VStack(spacing: .zero) {
            AppImage.dataUnavailable
                .dsIcon(DS.Size.iconAdd, weight: .semibold)
                .foregroundStyle(DS.Color.onDanger)
                .frame(width: DS.InfoScreens.heroTile, height: DS.InfoScreens.heroTile)
                .background(DS.Color.dangerFill, in: RoundedRectangle(cornerRadius: DS.Radius.card))
                .brutalBorder(radius: DS.Radius.card)
                .accessibilityHidden(true)

            Text(AppString.dataUnavailableTitle)
                .font(DS.Font.dialogTitle)
                .foregroundStyle(DS.Color.ink)
                .padding(.top, DS.Spacing.lg)
                .accessibilityAddTraits(.isHeader)

            Text(AppString.dataUnavailableMessage)
                .font(DS.Font.bodySmall)
                .foregroundStyle(DS.Color.ink2)
                .padding(.top, DS.Spacing.xsPlus)
                .frame(maxWidth: DS.InfoScreens.textWidth)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, DS.Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(DS.Color.bg)
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") {
    DataUnavailableView()
}

#Preview("Тёмная") {
    DataUnavailableView()
        .preferredColorScheme(.dark)
}
#endif

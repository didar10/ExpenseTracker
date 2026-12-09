//
//  DashboardEmptyState.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Пустая лента: иконка в пунктирной рамке, «Операций пока нет» и подсказка.
/// Если пусто только в выбранном периоде — кнопка «Все время»
struct DashboardEmptyState: View {

    // MARK: - Properties

    let hint: String
    /// nil — операций нет совсем, сбрасывать период незачем
    var onShowAllTime: (() -> Void)?

    // MARK: - Body

    var body: some View {
        VStack(spacing: .zero) {
            AppImage.textAlign
                .dsIcon(DS.Size.iconXL, weight: .semibold)
                .foregroundStyle(DS.Color.ink)
                .frame(width: DS.DashboardEmpty.frame, height: DS.DashboardEmpty.frame)
                .overlay {
                    RoundedRectangle(cornerRadius: DS.DashboardEmpty.frameRadius)
                        .strokeBorder(DS.Color.ink, style: StrokeStyle(lineWidth: DS.Stroke.regular, dash: DS.Stroke.dash))
                }
                .accessibilityHidden(true)

            Text(AppString.noTransactionsYet)
                .font(DS.Font.dialogTitle)
                .foregroundStyle(DS.Color.ink)
                .padding(.top, DS.Spacing.lg)
                .accessibilityAddTraits(.isHeader)

            Text(hint)
                .font(DS.Font.bodySmall)
                .foregroundStyle(DS.Color.ink2)
                .frame(maxWidth: DS.DashboardEmpty.hintWidth)
                .padding(.top, DS.DashboardEmpty.hintTop)

            if let onShowAllTime {
                Button(action: onShowAllTime) {
                    Text(AppString.periodAllTime)
                        .font(DS.Font.control)
                        .padding(.horizontal, DS.Spacing.lg)
                        .frame(minHeight: DS.Size.control)
                }
                .buttonStyle(.outlineClick)
                .padding(.top, DS.Spacing.lg)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Previews

#if DEBUG
private struct DashboardEmptyStatePreview: View {

    var body: some View {
        DSPreviewGallery {
            DSPreviewCase("Операций нет") {
                DashboardEmptyState(hint: AppString.noTransactionsHint)
            }
            DSPreviewCase("Пусто в периоде") {
                DashboardEmptyState(hint: AppString.noTransactionsInPeriod("Октябрь")) {}
            }
        }
    }
}

#Preview("Светлая") {
    DashboardEmptyStatePreview()
}

#Preview("Темная") {
    DashboardEmptyStatePreview()
        .preferredColorScheme(.dark)
}
#endif

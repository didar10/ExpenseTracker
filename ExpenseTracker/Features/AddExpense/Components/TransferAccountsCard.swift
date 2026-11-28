//
//  TransferAccountsCard.swift
//  ExpenseTracker
//
//  Created by Didar on 26.11.2026.
//

import SwiftUI

/// Карточка перевода «Откуда / Куда» вместо пилюли счета и ленты категорий:
/// две строки 62 pt со счетом и балансом «до → после», на стыке строк — желтая ⇄.
/// Баланс списания уходит в минус — красная обводка (сохранение при этом не блокируется)
struct TransferAccountsCard: View {

    // MARK: - Types

    /// Строка без SwiftData — для превью
    struct Row {
        let name: String
        let icon: Image
        let color: DS.AccountColor
        /// «78 300 ₸»
        let balance: String
        /// «28 300 ₸»; nil — суммы еще нет
        let balanceAfter: String?
        var isNegativeAfter = false
    }

    // MARK: - Properties

    /// nil — счет не выбран: пунктирная плашка «+» и «Выберите счёт»
    let from: Row?
    let to: Row?
    var isOverdrawn = false
    let onSelectFrom: () -> Void
    let onSelectTo: () -> Void
    let onSwap: () -> Void

    // MARK: - Body

    var body: some View {
        VStack(spacing: .zero) {
            rowButton(label: AppString.transferFrom, row: from, action: onSelectFrom)
            ListDivider()
            rowButton(label: AppString.transferTo, row: to, action: onSelectTo)
        }
        .background(DS.Color.surface, in: RoundedRectangle(cornerRadius: DS.Radius.card))
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.card))
        .brutalBorder(radius: DS.Radius.card, color: isOverdrawn ? DS.Color.danger : DS.Color.ink)
        .overlay(alignment: .trailing) {
            swapButton
                .padding(.trailing, DS.TransferCard.swapInset)
        }
    }
}

// MARK: - Subviews

private extension TransferAccountsCard {

    func rowButton(label: String, row: Row?, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.md) {
                Text(label)
                    .dsLabel()
                    .lineLimit(1)
                    .minimumScaleFactor(DS.TransferCard.labelMinimumScale)
                    .frame(width: DS.TransferCard.labelWidth, alignment: .leading)

                if let row {
                    accountChip(row)
                    accountText(row)
                } else {
                    placeholderChip
                    Text(AppString.transferChooseAccount)
                        .font(DS.Font.body.weight(.medium))
                        .foregroundStyle(DS.Color.ink2)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            // Справа место под ⇄
            .padding(.trailing, DS.TransferCard.swapReserve)
            .padding(.leading, DS.TransferCard.leadingPadding)
            .frame(maxWidth: .infinity, minHeight: DS.TransferCard.rowHeight, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.outlineClickSegment)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel(label: label, row: row))
        .accessibilityHint(AppString.dsChooseAccountHint)
    }

    func accountChip(_ row: Row) -> some View {
        row.icon
            .dsIcon(DS.Size.iconS, weight: .semibold)
            .foregroundStyle(row.color.foreground)
            .frame(width: DS.TransferCard.chipWidth, height: DS.TransferCard.chipHeight)
            .background(row.color.color, in: RoundedRectangle(cornerRadius: DS.TransferCard.chipRadius))
            .brutalBorder(radius: DS.TransferCard.chipRadius)
    }

    var placeholderChip: some View {
        DS.Icon.plus
            .dsIcon(DS.Size.iconS, weight: .semibold)
            .foregroundStyle(DS.Color.ink2)
            .frame(width: DS.TransferCard.chipWidth, height: DS.TransferCard.chipHeight)
            .background(DS.Color.bg, in: RoundedRectangle(cornerRadius: DS.TransferCard.chipRadius))
            .overlay {
                RoundedRectangle(cornerRadius: DS.TransferCard.chipRadius)
                    .strokeBorder(DS.Color.ink, style: StrokeStyle(lineWidth: DS.Stroke.regular, dash: DS.Stroke.dash))
            }
    }

    func accountText(_ row: Row) -> some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(row.name)
                .font(DS.Font.bodyBold)
                .foregroundStyle(DS.Color.ink)
                .lineLimit(1)

            balanceText(row)
                .font(DS.Font.moneySmall)
                .lineLimit(1)
                .minimumScaleFactor(DS.TransferCard.balanceMinimumScale)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// «78 300 ₸ → 28 300 ₸»: текущий баланс серым, итоговый — ink или красным при минусе
    func balanceText(_ row: Row) -> Text {
        let current = Text(row.balance).foregroundStyle(DS.Color.ink2)
        guard let after = row.balanceAfter else { return current }

        let arrow = Text(Constants.arrow).foregroundStyle(DS.Color.ink2)
        let result = Text(after).foregroundStyle(row.isNegativeAfter ? DS.Color.danger : DS.Color.ink)
        return Text("\(current)\(arrow)\(result)")
    }

    var swapButton: some View {
        Button(action: onSwap) {
            DS.Icon.transfer
                .dsIcon(DS.Size.iconM, weight: .bold)
                .frame(width: DS.TransferCard.swapSize, height: DS.TransferCard.swapSize)
        }
        .buttonStyle(PressIntoShadowStyle(variant: .primary, radius: DS.TransferCard.swapRadius))
        .frame(width: DS.TransferCard.swapSize, height: DS.TransferCard.swapSize)
        .accessibilityLabel(AppString.transferSwap)
    }

    func accessibilityLabel(label: String, row: Row?) -> String {
        guard let row else { return "\(label), \(AppString.transferChooseAccount)" }
        guard let after = row.balanceAfter else { return "\(label), \(row.name), \(row.balance)" }

        return "\(label), \(row.name), \(AppString.transferBalanceChange(current: row.balance, after: after))"
    }
}

// MARK: - Constants

private enum Constants {
    static let arrow = " → "
}

// MARK: - Previews

#if DEBUG
private enum TransferCardPreviewData {
    static let kaspi = TransferAccountsCard.Row(
        name: "Kaspi Gold", icon: Image(systemName: "building.columns"), color: .blue,
        balance: "78 300 ₸", balanceAfter: "28 300 ₸"
    )
    static let cash = TransferAccountsCard.Row(
        name: "Наличные", icon: Image(systemName: "banknote"), color: .orange,
        balance: "12 000 ₸", balanceAfter: "62 000 ₸"
    )
    static let freedom = TransferAccountsCard.Row(
        name: "Freedom", icon: Image(systemName: "wallet.bifold"), color: .green,
        balance: "49 300 ₸", balanceAfter: nil
    )
    static let cashOverdrawn = TransferAccountsCard.Row(
        name: "Наличные", icon: Image(systemName: "banknote"), color: .orange,
        balance: "12 000 ₸", balanceAfter: "−38 000 ₸", isNegativeAfter: true
    )
    static let kaspiIncoming = TransferAccountsCard.Row(
        name: "Kaspi Gold", icon: Image(systemName: "building.columns"), color: .blue,
        balance: "78 300 ₸", balanceAfter: "128 300 ₸"
    )
}

private struct TransferAccountsCardGallery: View {

    var body: some View {
        DSPreviewGallery {
            DSPreviewCase("Пусто: «Куда» не выбран") {
                TransferAccountsCard(from: TransferCardPreviewData.freedom, to: nil,
                                     onSelectFrom: {}, onSelectTo: {}, onSwap: {})
            }
            DSPreviewCase("Заполнено") {
                TransferAccountsCard(from: TransferCardPreviewData.kaspi, to: TransferCardPreviewData.cash,
                                     onSelectFrom: {}, onSelectTo: {}, onSwap: {})
            }
            DSPreviewCase("Ошибка: баланс в минус") {
                TransferAccountsCard(from: TransferCardPreviewData.cashOverdrawn, to: TransferCardPreviewData.kaspiIncoming,
                                     isOverdrawn: true, onSelectFrom: {}, onSelectTo: {}, onSwap: {})
            }
        }
    }
}

#Preview("Светлая") {
    TransferAccountsCardGallery()
}

#Preview("Темная") {
    TransferAccountsCardGallery()
        .preferredColorScheme(.dark)
}
#endif

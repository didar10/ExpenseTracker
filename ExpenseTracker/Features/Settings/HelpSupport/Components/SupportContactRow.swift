//
//  SupportContactRow.swift
//  ExpenseTracker
//
//  Created by Didar on 27.01.2026.
//

import SwiftUI

/// Строка контакта поддержки: нажатие открывает почту, сайт или Telegram,
/// долгое нажатие дает скопировать адрес — на случай, когда открывать нечем
struct SupportContactRow: View {

    // MARK: - Properties

    let contact: SupportContact

    @Environment(\.openURL) private var openURL

    // MARK: - Body

    var body: some View {
        Button(action: open) {
            label
        }
        .buttonStyle(.outlineClickSegment)
        .contextMenu {
            Button {
                UIPasteboard.general.string = contact.value
            } label: {
                Label {
                    Text(AppString.copy)
                } icon: {
                    AppImage.copy
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(contact.title)
        .accessibilityValue(contact.value)
        .accessibilityAddTraits(.isLink)
    }
}

// MARK: - Subviews

private extension SupportContactRow {

    var label: some View {
        HStack(spacing: DS.Spacing.md) {
            CategoryTile(icon: contact.icon, color: contact.color, size: .medium)

            VStack(alignment: .leading, spacing: DS.Settings.subtitleSpacing) {
                Text(contact.title)
                    .font(DS.Font.bodyBold)
                    .foregroundStyle(DS.Color.ink)
                Text(contact.value)
                    .font(DS.Font.moneySmall)
                    .foregroundStyle(DS.Color.ink2)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            AppImage.arrowUpRight
                .dsIcon(DS.Size.iconXS, weight: .semibold)
                .foregroundStyle(DS.Color.ink)
        }
        .settingsRowInsets()
        .contentShape(Rectangle())
    }
}

// MARK: - Actions

private extension SupportContactRow {

    func open() {
        guard let url = contact.url else { return }

        UIImpactFeedbackGenerator(style: .light).impactOccurred()

        // Открыть почту или Telegram может быть нечем: тогда адрес хотя бы
        // остается в буфере обмена, а не пропадает вместе с нажатием
        openURL(url) { accepted in
            guard !accepted else { return }

            UIPasteboard.general.string = contact.value
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
        }
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") { contactsPreview }
#Preview("Тёмная") { contactsPreview.preferredColorScheme(.dark) }

@MainActor
private var contactsPreview: some View {
    Card(padding: nil) {
        VStack(spacing: .zero) {
            SupportContactRow(contact: .email)
            ListDivider()
            SupportContactRow(contact: .telegram)
        }
    }
    .padding(DS.Spacing.xl)
    .background(DS.Color.bg)
}
#endif

//
//  IconButton.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Квадратная кнопка-иконка 44×44: «+» в заголовке, «×» на листе.
/// Без тени — «щелчок обводки»: тень в дизайн-системе только у главных действий
struct IconButton: View {

    // MARK: - Properties

    let icon: Image
    /// Обязательна: у кнопки нет текста, VoiceOver читает только эту подпись
    let accessibilityLabel: String
    let action: () -> Void

    // MARK: - Init

    init(icon: Image, accessibilityLabel: String, action: @escaping () -> Void) {
        self.icon = icon
        self.accessibilityLabel = accessibilityLabel
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            icon
                .dsIcon(DS.Size.iconL, weight: .semibold)
                .frame(width: DS.Size.control, height: DS.Size.control)
        }
        .buttonStyle(.outlineClick)
        .accessibilityLabel(accessibilityLabel)
    }
}

// MARK: - Previews

#if DEBUG
private struct IconButtonGallery: View {

    var body: some View {
        DSPreviewGallery {
            DSPreviewCase("Обычная") {
                HStack(spacing: DS.Spacing.md) {
                    IconButton(icon: DS.Icon.plus, accessibilityLabel: "Новый бюджет") {}
                    IconButton(icon: DS.Icon.close, accessibilityLabel: "Закрыть") {}
                }
            }
            DSPreviewCase("Нажата") {
                OutlineClickBody(shape: .bordered(radius: DS.Radius.control), fill: DS.Color.surface, isPressed: true) {
                    DS.Icon.plus
                        .dsIcon(DS.Size.iconL, weight: .semibold)
                        .frame(width: DS.Size.control, height: DS.Size.control)
                }
            }
            DSPreviewCase("Disabled") {
                IconButton(icon: DS.Icon.plus, accessibilityLabel: "Новый бюджет") {}
                    .disabled(true)
            }
        }
    }
}

#Preview("Светлая") {
    IconButtonGallery()
}

#Preview("Темная") {
    IconButtonGallery()
        .preferredColorScheme(.dark)
}
#endif

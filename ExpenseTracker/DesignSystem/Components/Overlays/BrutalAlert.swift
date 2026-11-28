//
//  BrutalAlert.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

extension View {

    /// Подтверждение опасного действия: заголовок, текст, красная кнопка и «Отмена».
    /// Обводка без тени, фон затемнен на 35%. Тап по затемнению — отмена
    func brutalAlert(
        isPresented: Binding<Bool>,
        title: String,
        message: String? = nil,
        confirmTitle: String,
        onConfirm: @escaping () -> Void,
        onCancel: @escaping () -> Void = {}
    ) -> some View {
        modifier(BrutalOverlayPresenter(isPresented: isPresented) { dismiss in
            BrutalAlertCard(
                title: title,
                message: message,
                confirmTitle: confirmTitle,
                onConfirm: { dismiss(onConfirm) },
                onCancel: { dismiss(onCancel) }
            )
        })
    }

    /// Сообщение без выбора: заголовок, текст и одна кнопка «ОК» без тени
    func brutalNotice(
        isPresented: Binding<Bool>,
        title: String,
        message: String? = nil,
        buttonTitle: String = AppString.ok
    ) -> some View {
        modifier(BrutalOverlayPresenter(isPresented: isPresented) { dismiss in
            BrutalNoticeCard(title: title, message: message, buttonTitle: buttonTitle) { dismiss(nil) }
        })
    }

    /// Общее сообщение о том, что изменения не записались на диск
    func saveErrorAlert(isPresented: Binding<Bool>) -> some View {
        brutalNotice(isPresented: isPresented, title: AppString.saveFailedTitle, message: AppString.saveFailedMessage)
    }
}

/// Карточка алерта. Отдельно от модификатора — для превью и снапшотов
struct BrutalAlertCard: View {

    // MARK: - Properties

    let title: String
    var message: String?
    let confirmTitle: String
    let onConfirm: () -> Void
    let onCancel: () -> Void

    // MARK: - Body

    var body: some View {
        BrutalDialog(title: title, message: message) {
            // Удаление — главное действие алерта: красная заливка и красная тень
            Button(action: onConfirm) {
                Text(confirmTitle)
                    .font(DS.Font.buttonSmall)
                    .frame(minHeight: DS.Size.menuRow)
            }
            .buttonStyle(PressIntoShadowStyle(variant: .dangerFilled))

            // «Отмена» без тени — «щелчок обводки»
            BrutalDialogButton(title: AppString.cancel, action: onCancel)
        }
    }
}

/// Карточка сообщения с одной кнопкой: ошибка сохранения и подобное
struct BrutalNoticeCard: View {

    // MARK: - Properties

    let title: String
    var message: String?
    var buttonTitle: String = AppString.ok
    let onDismiss: () -> Void

    // MARK: - Body

    var body: some View {
        BrutalDialog(title: title, message: message) {
            BrutalDialogButton(title: buttonTitle, action: onDismiss)
        }
    }
}

// MARK: - Layout

/// Общая раскладка алерта: заголовок, текст и столбик кнопок
private struct BrutalDialog<Buttons: View>: View {

    // MARK: - Properties

    let title: String
    let message: String?
    @ViewBuilder let buttons: Buttons

    // MARK: - Body

    var body: some View {
        VStack(spacing: .zero) {
            Text(title)
                .font(DS.Font.dialogTitle)
                .foregroundStyle(DS.Color.ink)
                .accessibilityAddTraits(.isHeader)

            if let message {
                Text(message)
                    .font(DS.Font.bodySmall)
                    .foregroundStyle(DS.Color.ink2)
                    .padding(.top, DS.Spacing.xsPlus)
            }

            VStack(spacing: DS.Spacing.smPlus) {
                buttons
            }
            .padding(.top, DS.Spacing.lg)
        }
        .multilineTextAlignment(.center)
        .padding(.top, DS.Spacing.xlPlus)
        .padding(.horizontal, DS.Spacing.lgPlus)
        .padding(.bottom, DS.Spacing.lg)
        .frame(maxWidth: DS.Size.dialogMaxWidth)
        .background(DS.Color.surface, in: RoundedRectangle(cornerRadius: DS.Radius.dialog))
        .brutalBorder(radius: DS.Radius.dialog)
        .padding(.horizontal, DS.Spacing.xxl)
    }
}

/// Кнопка алерта без тени — «щелчок обводки»
private struct BrutalDialogButton: View {

    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(DS.Font.buttonSmall)
                .frame(maxWidth: .infinity, minHeight: DS.Size.menuRow)
        }
        .buttonStyle(.outlineClick)
    }
}

// MARK: - Previews

#if DEBUG
private struct BrutalAlertPreview: View {

    @State private var isPresented = true

    var body: some View {
        DSPreviewGallery {
            PrimaryButton(title: "Удалить операцию", variant: .danger) { isPresented = true }
        }
        .brutalAlert(
            isPresented: $isPresented,
            title: "Удалить операцию?",
            message: "«Продукты на неделю» −4 850 ₸. Баланс счёта пересчитается.",
            confirmTitle: "Удалить",
            onConfirm: {}
        )
    }
}

#Preview("Светлая") {
    BrutalAlertPreview()
}

#Preview("Темная") {
    BrutalAlertPreview()
        .preferredColorScheme(.dark)
}

#Preview("Ошибка сохранения") {
    ZStack {
        DS.Color.bg.ignoresSafeArea()
        DS.Color.scrim.ignoresSafeArea()
        BrutalNoticeCard(title: AppString.saveFailedTitle, message: AppString.saveFailedMessage) {}
    }
}

#Preview("Ошибка сохранения · темная") {
    ZStack {
        DS.Color.bg.ignoresSafeArea()
        DS.Color.scrim.ignoresSafeArea()
        BrutalNoticeCard(title: AppString.saveFailedTitle, message: AppString.saveFailedMessage) {}
    }
    .preferredColorScheme(.dark)
}

#Preview("Без текста · xxxLarge") {
    ZStack {
        DS.Color.bg.ignoresSafeArea()
        DS.Color.scrim.ignoresSafeArea()
        BrutalAlertCard(title: "Удалить счёт?", confirmTitle: "Удалить", onConfirm: {}, onCancel: {})
    }
    .environment(\.dynamicTypeSize, .xxxLarge)
}
#endif

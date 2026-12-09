//
//  DS+Font.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

extension DS {

    /// Шрифтовые стили. Все масштабируются Dynamic Type относительно ближайшего текстового стиля.
    ///
    /// Unbounded и JetBrains Mono — через `Font.custom(_:size:relativeTo:)`.
    /// SF Pro — системными текстовыми стилями: их базовые размеры совпадают с макетом
    /// (callout 16, footnote 13, caption 12), а `Font.custom` не умеет выбрать системный шрифт по имени
    enum Font {

        // MARK: - Unbounded

        /// Заголовок экрана — Unbounded Bold 28
        static let screenTitle = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.screenTitle, relativeTo: .title)
        /// Заголовок листа — Unbounded Bold 22
        static let sheetTitle = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.sheetTitle, relativeTo: .title2)
        /// Заголовок алерта и пустого состояния — Unbounded Bold 20
        static let dialogTitle = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.dialogTitle, relativeTo: .title3)
        /// Сумма при вводе — Unbounded Bold 48
        static let amountXL = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountXL, relativeTo: .largeTitle)
        /// Знак ₸ после суммы при вводе — Unbounded Medium 48
        static let amountXLSign = SwiftUI.Font.custom(FontName.unboundedMedium.rawValue, size: Size.amountXL, relativeTo: .largeTitle)
        /// Знак ₸ после суммы на листе лимита — Unbounded Medium 22
        static let amountSignS = SwiftUI.Font.custom(FontName.unboundedMedium.rawValue, size: Size.amountS, relativeTo: .title2)
        /// Знак ₸ после суммы на низком экране — Unbounded Medium 40
        static let amountLSign = SwiftUI.Font.custom(FontName.unboundedMedium.rawValue, size: Size.amountL, relativeTo: .largeTitle)
        /// Месяц в календаре — Unbounded Bold 16
        static let monthTitle = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.monthTitle, relativeTo: .headline)
        /// Баланс, итоги — Unbounded Bold 40
        static let amountL = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountL, relativeTo: .largeTitle)
        /// Сумма в карточке «Можно потратить сегодня» — Unbounded Bold 28
        static let amountM = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountM, relativeTo: .title)
        /// Сумма нового бюджета — Unbounded Bold 44
        static let amountInput = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountInput, relativeTo: .largeTitle)
        /// Остаток лимита в карточке бюджетов — Unbounded Bold 34
        static let amountLimit = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountLimit, relativeTo: .largeTitle)
        /// Баланс в компактной шапке при прокрутке — Unbounded Bold 22
        static let amountS = SwiftUI.Font.custom(FontName.unboundedBold.rawValue, size: Size.amountS, relativeTo: .title2)

        // MARK: - SF Pro

        /// Основной текст — SF 16
        static let body = SwiftUI.Font.callout
        /// Названия в строках — SF Semibold 16
        static let bodyBold = SwiftUI.Font.callout.weight(.semibold)
        /// Текст алерта и пустого состояния — SF 15
        static let bodySmall = SwiftUI.Font.subheadline
        /// Подписи — SF 13
        static let caption = SwiftUI.Font.footnote
        /// Предупреждение под карточкой перевода — SF Medium 13
        static let captionMedium = SwiftUI.Font.footnote.weight(.medium)
        /// Мелкая подсказка над кнопкой — SF 12
        static let captionSmall = SwiftUI.Font.caption
        /// Подписи с акцентом: пилюля лимита, плашка темпа — SF Semibold 13
        static let captionBold = SwiftUI.Font.footnote.weight(.semibold)
        /// Подписи контролов: пилюля счета, период, поле — SF Semibold 15
        static let control = SwiftUI.Font.subheadline.weight(.semibold)
        /// Сегменты переключателя — SF Bold 15
        static let controlBold = SwiftUI.Font.subheadline.weight(.bold)
        /// Текст главной кнопки — SF Bold 17
        static let button = SwiftUI.Font.body.weight(.bold)
        /// Кнопки алерта — SF Bold 16
        static let buttonSmall = SwiftUI.Font.callout.weight(.bold)
        /// Метки разделов — SF Semibold 12; регистр и разрядку добавляет `.dsLabel()`
        static let label = SwiftUI.Font.caption.weight(.semibold)
        /// Мелкие метки: «Доходы» в карточке, подпись компактной шапки — SF Semibold 11
        static let labelSmall = SwiftUI.Font.caption2.weight(.semibold)

        // MARK: - JetBrains Mono

        /// Суммы в списках — JetBrains Mono Bold 15
        static let money = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.money, relativeTo: .subheadline)
        /// Значение суммы в поле ввода — JetBrains Mono Bold 16
        static let moneyField = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.moneyField, relativeTo: .callout)
        /// Цифры клавиатуры — JetBrains Mono Medium 24
        static let key = SwiftUI.Font.custom(FontName.jetBrainsMonoMedium.rawValue, size: Size.key, relativeTo: .title2)
        /// Операторы клавиатуры — JetBrains Mono Bold 26
        static let keyOperator = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.keyOperator, relativeTo: .title2)
        /// Строка выражения калькулятора — JetBrains Mono Medium 15
        static let expression = SwiftUI.Font.custom(FontName.jetBrainsMonoMedium.rawValue, size: Size.expression, relativeTo: .subheadline)
        /// Сумма под категорией в компактной ленте — JetBrains Mono Medium 11
        static let moneyTiny = SwiftUI.Font.custom(FontName.jetBrainsMonoMedium.rawValue, size: Size.moneyTiny, relativeTo: .caption2)
        /// Число дня в календаре — JetBrains Mono Medium 15
        static let calendarDay = SwiftUI.Font.custom(FontName.jetBrainsMonoMedium.rawValue, size: Size.calendarDay, relativeTo: .subheadline)
        /// Время на листе даты — JetBrains Mono Bold 16
        static let time = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.time, relativeTo: .callout)
        /// Бейдж «ПО УМОЛЧ.» у счета — JetBrains Mono Bold 10
        static let badgeSmall = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.badgeSmall, relativeTo: .caption2)
        /// Бейдж процента бюджета — JetBrains Mono Bold 12
        static let badge = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.moneySmall, relativeTo: .caption)
        /// Сумма внутри мелкой подсказки — JetBrains Mono Bold 12
        static let moneySmallBold = SwiftUI.Font.custom(FontName.jetBrainsMonoBold.rawValue, size: Size.moneySmall, relativeTo: .caption)
        /// Мелкие суммы и даты — JetBrains Mono Medium 12
        static let moneySmall = SwiftUI.Font.custom(FontName.jetBrainsMonoMedium.rawValue, size: Size.moneySmall, relativeTo: .caption)
    }
}

// MARK: - Sizes

extension DS.Font {

    enum Size {
        static let screenTitle: CGFloat = 28
        static let sheetTitle: CGFloat = 22
        static let dialogTitle: CGFloat = 20
        static let amountXL: CGFloat = 48
        static let amountL: CGFloat = 40
        static let amountInput: CGFloat = 44
        static let amountLimit: CGFloat = 34
        static let amountM: CGFloat = 28
        static let amountS: CGFloat = 22
        static let label: CGFloat = 12
        static let money: CGFloat = 15
        static let moneyField: CGFloat = 16
        static let key: CGFloat = 24
        static let keyOperator: CGFloat = 26
        static let expression: CGFloat = 15
        static let moneyTiny: CGFloat = 11
        static let moneySmall: CGFloat = 12
        static let badgeSmall: CGFloat = 10
        static let appName: CGFloat = 16
        static let monthTitle: CGFloat = 16
        static let calendarDay: CGFloat = 15
        static let time: CGFloat = 16
        /// Сегменты в три опции: «Расход | Доход | Перевод» — SF Bold 14
        static let segmentCompact: CGFloat = 14
    }

    /// Разрядка метки: 0.06em от 12 pt
    static let labelTracking: CGFloat = Size.label * 0.06
}

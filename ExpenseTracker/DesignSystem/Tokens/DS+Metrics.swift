//
//  DS+Metrics.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import CoreGraphics

extension DS {

    /// Толщина обводки
    enum Stroke {
        static let regular: CGFloat = 1.5
        /// Обводка нажатого или выбранного элемента
        static let pressed: CGFloat = 2.5
        /// Разделитель строк внутри списка
        static let hairline: CGFloat = 1
        /// Пунктир неактивной кнопки и пустого состояния
        static let dash: [CGFloat] = [4, 3]
    }

    /// Радиусы скругления
    enum Radius {
        /// Кнопки, поля, сегменты
        static let control: CGFloat = 12
        /// Карточки и списки
        static let card: CGFloat = 14
        /// Таббар и кнопка «+»
        static let tabBar: CGFloat = 16
        /// Крупные плитки: превью категории, иконка пустого состояния
        static let tile: CGFloat = 16
        /// Алерт
        static let dialog: CGFloat = 18
        /// Листы
        static let sheet: CGFloat = 22
    }

    /// Жесткая тень: сплошная, со сдвигом, без размытия.
    /// Только у главных действий — см. CLAUDE.md
    struct Shadow: Equatable {
        let x: CGFloat
        let y: CGFloat
        let radius: CGFloat

        /// Главное действие — 3×3
        static let hard = Shadow(x: 3, y: 3, radius: 0)

        /// Нажатие вдавливает кнопку на 2 pt: от тени остается полоска 1×1 (`.cta.press`)
        static let pressDepth: CGFloat = 2
    }

    /// Размеры общих элементов
    enum Size {
        /// Кнопки-иконки, пилюли, период, сегменты
        static let control: CGFloat = 44
        /// Поле ввода
        static let field: CGFloat = 52
        /// Главная кнопка
        static let primaryButton: CGFloat = 56
        /// Строка списка
        static let row: CGFloat = 64
        /// Строка списка с плиткой 34: настройки, категории, статистика
        static let listRow: CGFloat = 56
        /// Ширина подсказки под заголовком пустого состояния
        static let hintWidth: CGFloat = 260
        /// Строка меню, кнопка алерта
        static let menuRow: CGFloat = 50
        /// Алерт не растягивается на всю ширину iPad
        static let dialogMaxWidth: CGFloat = 420
        /// Панель таббара и кнопка «+»
        static let tabBar: CGFloat = 64
        /// Плашка вкладки
        static let tabItem: CGFloat = 48

        /// Иконки
        static let iconXS: CGFloat = 14
        static let iconS: CGFloat = 16
        static let iconM: CGFloat = 18
        static let iconL: CGFloat = 20
        static let iconXL: CGFloat = 22
        static let iconTab: CGFloat = 24
        static let iconAdd: CGFloat = 28
    }

    /// Шкала отступов. Основные шаги кратны 4; `…Plus` — промежуточные шаги макетов
    /// (14 — внутренний отступ строк и полей, 22 — отступ раздела, 10 и 6 — мелкие зазоры)
    enum Spacing {
        static let xxs: CGFloat = 2
        static let xs: CGFloat = 4
        static let xsPlus: CGFloat = 6
        static let sm: CGFloat = 8
        static let smPlus: CGFloat = 10
        static let md: CGFloat = 12
        static let mdPlus: CGFloat = 14
        static let lg: CGFloat = 16
        static let lgPlus: CGFloat = 18
        static let xl: CGFloat = 20
        static let xlPlus: CGFloat = 22
        static let xxl: CGFloat = 24
        static let xxlPlus: CGFloat = 26
        static let xxxl: CGFloat = 28
    }
}

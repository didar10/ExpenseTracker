//
//  DS+InfoScreens.swift
//  ExpenseTracker
//
//  Created by Didar on 28.11.2026.
//

import CoreGraphics

extension DS {

    /// Экраны без отдельного макета: онбординг, справка, правовые документы, «база недоступна».
    /// Собраны из компонентов и пропорций соседних экранов — `Settings.html`, пустых состояний
    enum InfoScreens {
        /// Иконка пустого состояния и вводной карточки — как у «Нет счетов»
        static let heroTile: CGFloat = 60
        /// Крупная плитка страницы онбординга
        static let onboardingTile: CGFloat = 120
        static let onboardingTileRadius: CGFloat = 28
        /// Иконка в плитке онбординга
        static let onboardingIcon: CGFloat = 52
        /// Точка индикатора страниц и вытянутая активная точка
        static let pageDot: CGFloat = 8
        static let pageDotActive: CGFloat = 24
        /// Ширина текста под заголовком — как у подсказок пустых состояний
        static let textWidth: CGFloat = 300
        /// Повернутая стрелка раскрытого ответа
        static let expandedChevronDegrees: Double = 180
    }
}

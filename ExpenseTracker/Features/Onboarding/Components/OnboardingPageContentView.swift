//
//  OnboardingPageContentView.swift
//  ExpenseTracker
//
//  Created by Didar on 03.09.2026.
//

import SwiftUI

/// Страница приветственного экрана: крупная плитка, заголовок и пояснение.
/// Части появляются по очереди, поэтому взгляд идет сверху вниз
struct OnboardingPageContentView: View {

    // MARK: - Properties

    let page: OnboardingPage
    let isVisible: Bool

    // MARK: - Body

    var body: some View {
        VStack(spacing: DS.Spacing.xxxl) {
            heroTile

            textBlock
        }
        .padding(.horizontal, DS.Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Subviews

private extension OnboardingPageContentView {

    var heroTile: some View {
        page.icon
            .dsIcon(DS.InfoScreens.onboardingIcon, weight: .semibold, relativeTo: .largeTitle)
            .foregroundStyle(page.color.foreground)
            .frame(width: DS.InfoScreens.onboardingTile, height: DS.InfoScreens.onboardingTile)
            .background(page.color.color, in: RoundedRectangle(cornerRadius: DS.InfoScreens.onboardingTileRadius))
            .brutalBorder(radius: DS.InfoScreens.onboardingTileRadius)
            .onboardingAppearance(isVisible: isVisible)
            .accessibilityHidden(true)
    }

    var textBlock: some View {
        VStack(spacing: DS.Spacing.md) {
            Text(page.title)
                .font(DS.Font.screenTitle)
                .foregroundStyle(DS.Color.ink)
                .onboardingAppearance(isVisible: isVisible, delay: Constants.titleDelay)

            Text(page.subtitle)
                .font(DS.Font.body)
                .foregroundStyle(DS.Color.ink2)
                .frame(maxWidth: DS.InfoScreens.textWidth)
                .onboardingAppearance(isVisible: isVisible, delay: Constants.subtitleDelay)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Constants

private extension OnboardingPageContentView {

    /// Задержки появления — анимация, а не геометрия
    enum Constants {
        static let titleDelay: Double = 0.07
        static let subtitleDelay: Double = 0.14
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Приветствие · светлая") {
    OnboardingPageContentView(page: .welcome, isVisible: true)
        .background(DS.Color.bg)
}

#Preview("Приветствие · тёмная") {
    OnboardingPageContentView(page: .welcome, isVisible: true)
        .background(DS.Color.bg)
        .preferredColorScheme(.dark)
}

#Preview("Бюджеты · светлая") {
    OnboardingPageContentView(page: .budgets, isVisible: true)
        .background(DS.Color.bg)
}

#Preview("Бюджеты · тёмная") {
    OnboardingPageContentView(page: .budgets, isVisible: true)
        .background(DS.Color.bg)
        .preferredColorScheme(.dark)
}
#endif

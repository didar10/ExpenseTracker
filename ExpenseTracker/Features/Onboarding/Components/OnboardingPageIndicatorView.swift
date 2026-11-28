//
//  OnboardingPageIndicatorView.swift
//  ExpenseTracker
//
//  Created by Didar on 03.09.2026.
//

import SwiftUI

/// Индикатор страниц: активная точка вытягивается в капсулу цвета ink.
/// Системный индикатор TabView этого не умеет
struct OnboardingPageIndicatorView: View {

    // MARK: - Properties

    let pages: [OnboardingPage]
    let currentPage: OnboardingPage

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    // MARK: - Body

    var body: some View {
        HStack(spacing: DS.Spacing.xsPlus) {
            ForEach(pages) { page in
                Capsule()
                    .fill(page == currentPage ? DS.Color.ink : DS.Color.inkDisabled)
                    .frame(
                        width: page == currentPage ? DS.InfoScreens.pageDotActive : DS.InfoScreens.pageDot,
                        height: DS.InfoScreens.pageDot
                    )
            }
        }
        .animation(reduceMotion ? nil : DS.Motion.tabSwitch, value: currentPage)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(
            AppString.onboardingPagePosition(
                current: (pages.firstIndex(of: currentPage) ?? 0) + 1,
                total: pages.count
            )
        )
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") { indicatorPreview }
#Preview("Тёмная") { indicatorPreview.preferredColorScheme(.dark) }

@MainActor
private var indicatorPreview: some View {
    VStack(spacing: DS.Spacing.xl) {
        OnboardingPageIndicatorView(pages: OnboardingPage.allCases, currentPage: .welcome)
        OnboardingPageIndicatorView(pages: OnboardingPage.allCases, currentPage: .statistics)
    }
    .padding(DS.Spacing.lg)
    .background(DS.Color.bg)
}
#endif

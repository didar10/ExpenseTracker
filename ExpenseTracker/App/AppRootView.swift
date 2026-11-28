//
//  AppRootView.swift
//  ExpenseTracker
//
//  Created by Didar on 20.12.2025.
//

import SwiftUI
import SwiftData

struct AppRootView: View {

    // MARK: - Properties

    @Environment(\.repositories) private var repositories
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var onboardingStore = OnboardingStore()

    // MARK: - Computed Properties

    /// Онбординг уходит от пользователя, приложение приходит из глубины:
    /// переход в одну сторону, вернуться на приветственный экран нельзя
    private var appTransition: AnyTransition {
        reduceMotion
            ? .opacity
            : .opacity.combined(with: .scale(scale: DS.Motion.AppEntry.appEnterScale))
    }

    private var onboardingTransition: AnyTransition {
        reduceMotion
            ? .opacity
            : .opacity.combined(with: .scale(scale: DS.Motion.AppEntry.onboardingExitScale))
    }

    private var transitionAnimation: Animation {
        reduceMotion
            ? .easeOut(duration: DS.Motion.AppEntry.reducedDuration)
            : .spring(response: DS.Motion.AppEntry.response, dampingFraction: DS.Motion.AppEntry.dampingFraction)
    }

    // MARK: - Body

    var body: some View {
        ZStack {
            if onboardingStore.isCompleted {
                RootTabView()
                    .transition(appTransition)
            } else {
                OnboardingView(store: onboardingStore)
                    .transition(onboardingTransition)
            }
        }
        .animation(transitionAnimation, value: onboardingStore.isCompleted)
        .task {
            repositories.appData.seedDefaultsIfNeeded()
        }
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Онбординг · светлая") {
    AppRootView()
        .fixture(FixtureEnvironment(.empty))
}

#Preview("Онбординг · темная") {
    AppRootView()
        .fixture(FixtureEnvironment(.empty))
        .preferredColorScheme(.dark)
}
#endif

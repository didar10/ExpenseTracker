//
//  SettingsCoordinator.swift
//  ExpenseTracker
//
//  Created by Didar on 23.08.2026.
//

import Foundation

/// Экраны, которые открываются из настроек
enum SettingsRoute: Identifiable, Hashable {
    case accounts
    case categories
    case privacyPolicy
    case helpSupport
    case termsOfService
    #if DEBUG
    case designSystemCatalog
    #endif

    var id: Self { self }

    /// Открывается на весь экран, а не листом
    var isFullScreen: Bool {
        self == .categories
    }
}

/// Координатор настроек: хранит текущий открытый экран и управляет переходами.
/// View не знает, какой экран стоит за пунктом меню, — только сообщает о намерении.
@MainActor
@Observable
final class SettingsCoordinator {

    // MARK: - Properties

    var activeRoute: SettingsRoute?

    /// Открытый экран, если он показывается листом
    var sheetRoute: SettingsRoute? {
        get { activeRoute.flatMap { $0.isFullScreen ? nil : $0 } }
        set { setRoute(newValue, fullScreen: false) }
    }

    /// Открытый экран, если он показывается на весь экран
    var fullScreenRoute: SettingsRoute? {
        get { activeRoute.flatMap { $0.isFullScreen ? $0 : nil } }
        set { setRoute(newValue, fullScreen: true) }
    }

    // MARK: - Actions

    func show(_ route: SettingsRoute) {
        activeRoute = route
    }

    func dismiss() {
        activeRoute = nil
    }

    // MARK: - Private Methods

    /// Закрытие одного способа показа не сбрасывает экран, открытый другим
    private func setRoute(_ route: SettingsRoute?, fullScreen: Bool) {
        if let route {
            activeRoute = route
        } else if activeRoute?.isFullScreen == fullScreen {
            activeRoute = nil
        }
    }
}

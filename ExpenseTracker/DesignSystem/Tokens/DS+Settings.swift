import SwiftUI

extension DS {
    enum Settings {
        static let sectionSpacing = DS.Spacing.xlPlus
        static let labelInset = DS.Spacing.xxs
        static let rowHeight = DS.Size.listRow
        static let rowTrailing = DS.Spacing.mdPlus
        static let subtitleSpacing = DS.Spacing.xxs
        static let footerTop = DS.Spacing.xxlPlus
    }
}

extension DS.Font {
    /// Название приложения в подписи версии.
    static let appName = SwiftUI.Font.custom(DS.FontName.unboundedBold.rawValue, size: DS.Font.Size.appName, relativeTo: .headline)
}

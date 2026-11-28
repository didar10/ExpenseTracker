import CoreGraphics

extension DS {
    /// Размеры CategoriesManage, CategoriesEdit и CategoriesEmpty.
    enum CategoryManagement {
        static let sectionSpacing = DS.Spacing.mdPlus
        static let rowHeight = DS.Size.listRow
        static let captionSpacing = DS.Spacing.xxs
        static let deleteSize: CGFloat = 26
        static let emptyIconSize: CGFloat = 60
        static let emptyVerticalPadding = DS.Spacing.xxlPlus
        static let minimumScale: CGFloat = 0.7
    }
}

//
//  BrutalMenu.swift
//  ExpenseTracker
//
//  Created by Didar on 25.11.2026.
//

import SwiftUI

/// Пункт меню
struct BrutalMenuItem: Identifiable {

    // MARK: - Types

    enum Role {
        case normal
        /// Красный текст: «Удалить»
        case destructive
    }

    // MARK: - Properties

    let id = UUID()
    let title: String
    var icon: Image?
    var role: Role = .normal
    /// Выбранный пункт залит accent и отмечен галочкой
    var isSelected = false
    let action: () -> Void
}

extension View {

    /// Меню под (или над) View, к которой применен модификатор: строки по 50 pt,
    /// выбранная — accent. Обводка без тени, фон затемнен на 35%.
    ///
    /// `liftsSource: true` — источник рисуется поверх затемнения карточкой,
    /// как строка операции в контекстном меню
    func brutalMenu(
        isPresented: Binding<Bool>,
        items: [BrutalMenuItem],
        alignment: HorizontalAlignment = .leading,
        minWidth: CGFloat = BrutalMenuMetrics.minWidth,
        liftsSource: Bool = false
    ) -> some View {
        modifier(BrutalMenuModifier(
            isPresented: isPresented,
            items: items,
            alignment: alignment,
            minWidth: minWidth,
            liftsSource: liftsSource
        ))
    }
}

/// Размеры из `Design/html/TxContextMenu.html` и `MainPeriodMenu.html` (.menu)
enum BrutalMenuMetrics {
    static let minWidth: CGFloat = 220
    /// Меню периода уже контекстного
    static let periodMinWidth: CGFloat = 200
    /// Зазор между источником и меню
    static let gap: CGFloat = 8
    static let rowPadding: CGFloat = 16
    /// Отступ от краев экрана, если меню не помещается
    static let screenMargin: CGFloat = 20
}

// MARK: - Modifier

private struct BrutalMenuModifier: ViewModifier {

    // MARK: - Properties

    @Binding var isPresented: Bool
    let items: [BrutalMenuItem]
    let alignment: HorizontalAlignment
    let minWidth: CGFloat
    let liftsSource: Bool

    /// Рамка источника в объекте, а не в значении: лист меню читает ее в своем body
    /// и обновляется вместе с ней. Значение, захваченное замыканием fullScreenCover,
    /// оставалось нулевым, если body модификатора не перерисовывался — меню прилипало к углу
    @State private var source = BrutalMenuSource()

    // MARK: - Body

    func body(content: Content) -> some View {
        content
            .onGeometryChange(for: CGRect.self) { proxy in
                proxy.frame(in: .global)
            } action: { frame in
                source.frame = frame
            }
            .modifier(BrutalOverlayPresenter(isPresented: $isPresented) { dismiss in
                BrutalMenuLayout(
                    source: source,
                    alignment: alignment,
                    lifted: liftsSource ? AnyView(liftedSource(content)) : nil
                ) {
                    BrutalMenuList(items: items, minWidth: minWidth) { item in
                        dismiss(item.action)
                    }
                }
            })
    }

    private func liftedSource(_ content: Content) -> some View {
        content
            .background(DS.Color.surface, in: RoundedRectangle(cornerRadius: DS.Radius.card))
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.card))
            .brutalBorder(radius: DS.Radius.card)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}

// MARK: - Source

/// Рамка источника меню в координатах окна
@Observable
private final class BrutalMenuSource {
    var frame: CGRect = .zero
}

// MARK: - Layout

/// Ставит меню у источника: под ним, а если не помещается — над ним
private struct BrutalMenuLayout<Menu: View>: View {

    // MARK: - Properties

    let source: BrutalMenuSource
    let alignment: HorizontalAlignment
    let lifted: AnyView?
    @ViewBuilder let menu: Menu

    // MARK: - Body

    var body: some View {
        GeometryReader { proxy in
            BrutalMenuPlacement(
                sourceFrame: source.frame,
                alignment: alignment,
                safeArea: proxy.safeAreaInsets
            ) {
                if let lifted {
                    lifted
                        .frame(width: source.frame.width, height: source.frame.height)
                        .layoutValue(key: IsLiftedSource.self, value: true)
                }

                menu
            }
        }
        .ignoresSafeArea()
    }
}

/// Помечает приподнятую копию источника: она встает точно на место источника
private struct IsLiftedSource: LayoutValueKey {
    static let defaultValue = false
}

/// Раскладка вместо смещения по измеренному размеру: размер меню известен
/// до первого кадра, и меню не прыгает из угла на место при появлении
private struct BrutalMenuPlacement: Layout {

    // MARK: - Properties

    let sourceFrame: CGRect
    let alignment: HorizontalAlignment
    let safeArea: EdgeInsets

    // MARK: - Layout

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for subview in subviews {
            if subview[IsLiftedSource.self] {
                subview.place(
                    at: CGPoint(x: bounds.minX + sourceFrame.minX, y: bounds.minY + sourceFrame.minY),
                    proposal: ProposedViewSize(sourceFrame.size)
                )
            } else {
                let size = subview.sizeThatFits(.unspecified)
                let origin = menuOrigin(size: size, in: bounds)
                subview.place(at: CGPoint(x: bounds.minX + origin.x, y: bounds.minY + origin.y), proposal: ProposedViewSize(size))
            }
        }
    }

    // MARK: - Private Methods

    private func menuOrigin(size: CGSize, in bounds: CGRect) -> CGPoint {
        let safeBottom = bounds.height - safeArea.bottom
        let margin = BrutalMenuMetrics.screenMargin

        let preferredX = alignment == .trailing ? sourceFrame.maxX - size.width : sourceFrame.minX
        let x = min(max(preferredX, margin), bounds.width - size.width - margin)

        let below = sourceFrame.maxY + BrutalMenuMetrics.gap
        let above = sourceFrame.minY - BrutalMenuMetrics.gap - size.height
        let y = below + size.height <= safeBottom || above < safeArea.top ? below : above

        return CGPoint(x: x, y: y)
    }
}

// MARK: - List

/// Список пунктов. Отдельно от модификатора — для превью и снапшотов
struct BrutalMenuList: View {

    // MARK: - Properties

    let items: [BrutalMenuItem]
    var minWidth: CGFloat = BrutalMenuMetrics.minWidth
    let onSelect: (BrutalMenuItem) -> Void

    // MARK: - Body

    var body: some View {
        VStack(spacing: .zero) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                if index > .zero {
                    ListDivider()
                }

                row(item)
            }
        }
        .frame(minWidth: minWidth)
        .background(DS.Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.card))
        .brutalBorder(radius: DS.Radius.card)
    }

    private func row(_ item: BrutalMenuItem) -> some View {
        Button {
            onSelect(item)
        } label: {
            HStack(spacing: BrutalMenuMetrics.rowPadding) {
                Text(item.title)
                    .font(DS.Font.bodyBold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if item.isSelected {
                    DS.Icon.checkmark
                        .dsIcon(DS.Size.iconM, weight: .bold)
                        .accessibilityHidden(true)
                } else if let icon = item.icon {
                    icon
                        .dsIcon(DS.Size.iconM, weight: .medium)
                        .accessibilityHidden(true)
                }
            }
            .foregroundStyle(foreground(item))
            .padding(.horizontal, BrutalMenuMetrics.rowPadding)
            .frame(minHeight: DS.Size.menuRow)
            .background(item.isSelected ? DS.Color.accent : .clear)
            .contentShape(Rectangle())
        }
        // Строка меню — «щелчок обводки» с обводкой внутрь строки
        .buttonStyle(.outlineClickSegment)
        .accessibilityAddTraits(item.isSelected ? .isSelected : [])
    }

    private func foreground(_ item: BrutalMenuItem) -> Color {
        if item.isSelected { return DS.Color.onAccent }
        return item.role == .destructive ? DS.Color.danger : DS.Color.ink
    }
}

// MARK: - Previews

#if DEBUG
private struct BrutalMenuPreview: View {

    @State private var isPeriodMenuShown = true
    @State private var isRowMenuShown = false

    var body: some View {
        DSPreviewGallery {
            HStack {
                Spacer()
                PeriodSelector(title: "Ноябрь", isNextEnabled: false, onPrevious: {}, onNext: {}) {
                    isPeriodMenuShown = true
                }
                .brutalMenu(
                    isPresented: $isPeriodMenuShown,
                    items: [
                        BrutalMenuItem(title: "Неделя") {},
                        BrutalMenuItem(title: "Месяц", isSelected: true) {},
                        BrutalMenuItem(title: "Год") {},
                        BrutalMenuItem(title: "Всё время") {}
                    ],
                    alignment: .trailing,
                    minWidth: BrutalMenuMetrics.periodMinWidth
                )
            }

            TransactionRow(title: "Еда", subtitle: "Продукты на неделю", amount: "−4 850",
                           icon: Image(systemName: "cup.and.saucer"), color: .green)
                .onLongPressGesture { isRowMenuShown = true }
                .brutalMenu(
                    isPresented: $isRowMenuShown,
                    items: [
                        BrutalMenuItem(title: "Изменить", icon: Image(systemName: "pencil")) {},
                        BrutalMenuItem(title: "Дублировать", icon: Image(systemName: "plus.square.on.square")) {},
                        BrutalMenuItem(title: "Удалить", icon: Image(systemName: "trash"), role: .destructive) {}
                    ],
                    liftsSource: true
                )
        }
    }
}

#Preview("Меню периода · светлая") {
    BrutalMenuPreview()
}

#Preview("Меню периода · темная") {
    BrutalMenuPreview()
        .preferredColorScheme(.dark)
}

#Preview("Список: выбранный и удаление") {
    DSPreviewGallery {
        BrutalMenuList(items: [
            BrutalMenuItem(title: "Месяц", isSelected: true) {},
            BrutalMenuItem(title: "Изменить", icon: Image(systemName: "pencil")) {},
            BrutalMenuItem(title: "Удалить", icon: Image(systemName: "trash"), role: .destructive) {}
        ]) { _ in }
        .fixedSize()
    }
}
#endif

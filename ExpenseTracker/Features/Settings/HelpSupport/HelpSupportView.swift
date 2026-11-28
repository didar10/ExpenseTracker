//
//  HelpSupportView.swift
//  ExpenseTracker
//
//  Created by Didar on 27.01.2026.
//

import SwiftUI

/// Справка: способы связи, частые вопросы и кнопка письма в поддержку
struct HelpSupportView: View {

    // MARK: - Properties

    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var expandedFAQ: UUID?

    // MARK: - Init

    /// `expandedFAQ` — для превью и снапшотов раскрытого ответа
    init(expandedFAQ: UUID? = nil) {
        _expandedFAQ = State(initialValue: expandedFAQ)
    }

    // MARK: - Body

    var body: some View {
        BrutalSheetLayout(title: AppString.helpShort) {
            ScrollView {
                VStack(alignment: .leading, spacing: DS.Spacing.xlPlus) {
                    Text(AppString.helpSupportIntro)
                        .font(DS.Font.bodySmall)
                        .foregroundStyle(DS.Color.ink2)
                        .fixedSize(horizontal: false, vertical: true)

                    contactsSection
                    faqSection
                    contactCard
                }
                .padding(.bottom, DS.Spacing.xxl)
            }
            .scrollIndicators(.hidden)
        }
    }
}

// MARK: - Subviews

private extension HelpSupportView {

    var contactsSection: some View {
        section(AppString.quickActions) {
            Card(padding: nil) {
                VStack(spacing: .zero) {
                    ForEach(SupportContact.all) { contact in
                        SupportContactRow(contact: contact)

                        if contact.id != SupportContact.all.last?.id {
                            ListDivider()
                        }
                    }
                }
            }
        }
    }

    var faqSection: some View {
        section(AppString.faq) {
            VStack(spacing: DS.Spacing.smPlus) {
                ForEach(FAQItem.all) { item in
                    FAQItemView(item: item, isExpanded: expandedFAQ == item.id) {
                        toggle(item)
                    }
                }
            }
        }
    }

    var contactCard: some View {
        Card(style: .dashed) {
            VStack(spacing: DS.Spacing.md) {
                VStack(spacing: DS.Spacing.xsPlus) {
                    Text(AppString.noAnswerFound)
                        .font(DS.Font.dialogTitle)
                        .foregroundStyle(DS.Color.ink)
                        .accessibilityAddTraits(.isHeader)
                    Text(AppString.supportAvailable)
                        .font(DS.Font.bodySmall)
                        .foregroundStyle(DS.Color.ink2)
                }
                .multilineTextAlignment(.center)

                Button(action: writeToSupport) {
                    HStack(spacing: DS.Spacing.sm) {
                        AppImage.envelope
                            .dsIcon(DS.Size.iconM, weight: .semibold)
                            .accessibilityHidden(true)
                        Text(AppString.contactSupport)
                            .font(DS.Font.button)
                    }
                    .frame(maxWidth: .infinity, minHeight: DS.Size.menuRow)
                }
                .buttonStyle(.outlineClick)
            }
            .frame(maxWidth: .infinity)
        }
    }

    func section<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: DS.Spacing.sm) {
            Text(title)
                .dsLabel()
                .padding(.horizontal, DS.Spacing.xxs)
                .accessibilityAddTraits(.isHeader)
            content()
        }
    }
}

// MARK: - Actions

private extension HelpSupportView {

    func toggle(_ item: FAQItem) {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()

        withAnimation(reduceMotion ? nil : DS.Motion.toggle) {
            expandedFAQ = expandedFAQ == item.id ? nil : item.id
        }
    }

    func writeToSupport() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()

        guard let url = SupportContact.email.url else { return }

        openURL(url) { accepted in
            guard !accepted else { return }

            UIPasteboard.general.string = SupportContact.email.value
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
        }
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Светлая") {
    HelpSupportView()
}

#Preview("Тёмная") {
    HelpSupportView()
        .preferredColorScheme(.dark)
}

#Preview("Ответ раскрыт") {
    HelpSupportView(expandedFAQ: FAQItem.all.first?.id)
}

#Preview("Ответ раскрыт · тёмная") {
    HelpSupportView(expandedFAQ: FAQItem.all.first?.id)
        .preferredColorScheme(.dark)
}
#endif

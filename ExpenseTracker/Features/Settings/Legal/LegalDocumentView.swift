//
//  LegalDocumentView.swift
//  ExpenseTracker
//
//  Created by Didar on 02.09.2026.
//

import SwiftUI

/// Экран правового документа: вводная карточка и пронумерованные разделы
struct LegalDocumentView: View {

    // MARK: - Properties

    let document: LegalDocument

    // MARK: - Body

    var body: some View {
        BrutalSheetLayout(title: document.shortTitle) {
            ScrollView {
                VStack(spacing: DS.Spacing.md) {
                    LegalIntroCardView(document: document)

                    ForEach(Array(document.sections.enumerated()), id: \.element.id) { index, section in
                        LegalSectionCardView(
                            number: index + 1,
                            color: document.color,
                            title: section.title,
                            content: section.content
                        )
                    }
                }
                .padding(.bottom, DS.Spacing.xxl)
            }
            .scrollIndicators(.hidden)
        }
    }
}

// MARK: - Previews

#if DEBUG
#Preview("Политика · светлая") {
    LegalDocumentView(document: .privacyPolicy)
}

#Preview("Политика · тёмная") {
    LegalDocumentView(document: .privacyPolicy)
        .preferredColorScheme(.dark)
}

#Preview("Условия · светлая") {
    LegalDocumentView(document: .termsOfService)
}

#Preview("Условия · тёмная") {
    LegalDocumentView(document: .termsOfService)
        .preferredColorScheme(.dark)
}
#endif

//
//  FeatureSnapshotTests.swift
//  ExpenseTrackerTests
//
//  Created by Didar on 28.11.2026.
//

import SwiftData
import SwiftUI
import Testing
@testable import ExpenseTracker

/// Эталоны экранов по списку `Design/README.md`: каждое состояние на iPhone 15 и SE, светлая и темная тема.
///
/// Снимаются только состояния, которые не зависят от сегодняшней даты: данные лежат в прошлом
/// или экран получает «сегодня» снаружи (`SnapshotClock`). Главная, статистика и операции категории
/// берут дату из `Date()` внутри — их эталоны устаревали бы каждый день, они проверяются превью.
/// Алерты показываются через fullScreenCover и в снимок иерархии не попадают —
/// карточка накладывается вручную (`saveErrorPreview()`, `dsOverlayPreview`)
@MainActor
@Suite(.serialized)
struct FeatureSnapshotTests {

    // MARK: - Data

    /// «Сегодня» для экранов, принимающих дату снаружи
    private static let now = Calendar.current.date(from: DateComponents(year: 2026, month: 11, day: 25, hour: 12)) ?? .now
    /// Дата операций для редактирования: никогда не попадает в текущий месяц
    private static let pastDate = Calendar.current.date(from: DateComponents(year: 2025, month: 3, day: 10, hour: 14)) ?? .now

    private struct Seed {
        let environment: FixtureEnvironment
        let accounts: [Account]
        let categories: [ExpenseTracker.Category]
    }

    /// Счета и категории без операций текущего месяца: суммы и траты не зависят от даты
    private func seed(empty: Bool = false) throws -> Seed {
        let environment = SnapshotEnvironment.make(.empty)
        guard !empty else { return Seed(environment: environment, accounts: [], categories: []) }

        let accounts = [
            Account(name: "Kaspi Gold", icon: "creditcard", color: "yellow", initialBalance: 186_400, isDefault: true),
            Account(name: "Freedom", icon: "building.columns", color: "green", initialBalance: 49_300),
            Account(name: "Наличные", icon: "banknote", color: "orange", initialBalance: 12_000)
        ]
        for (index, account) in accounts.enumerated() {
            account.sortOrder = index
            environment.context.insert(account)
        }

        let categories = [
            ExpenseTracker.Category(name: "Продукты", icon: "basket", colorHex: "#8EE3A1", type: .expense),
            ExpenseTracker.Category(name: "Кафе", icon: "cup.and.saucer", colorHex: "#FFB0A8", type: .expense),
            ExpenseTracker.Category(name: "Транспорт", icon: "car", colorHex: "#A8C8FF", type: .expense),
            ExpenseTracker.Category(name: "Зарплата", icon: "banknote", colorHex: "#FFD60A", type: .income)
        ]
        categories.forEach(environment.context.insert)
        try environment.context.save()
        return Seed(environment: environment, accounts: accounts, categories: categories)
    }

    private func sampleEnvironment() -> FixtureEnvironment {
        SnapshotEnvironment.make(.sample, now: Self.now)
    }

    // MARK: - Add Transaction

    @Test func addExpense() throws {
        let seed = try seed()
        assertScreenSnapshots(of: AddTransactionView(viewModel: AddTransactionViewModel(accountSelection: AccountSelectionStore(), now: Self.now)).fixture(seed.environment))
    }

    @Test func addTransactionEmpty() throws {
        let seed = try seed(empty: true)
        assertScreenSnapshots(of: AddTransactionView(viewModel: AddTransactionViewModel(accountSelection: AccountSelectionStore(), now: Self.now)).fixture(seed.environment))
    }

    @Test func editExpense() throws {
        let seed = try seed()
        let transaction = ExpenseTracker.Transaction(
            amount: 4_850, date: Self.pastDate, note: "Продукты на неделю",
            type: .expense, category: seed.categories[0], account: seed.accounts[0]
        )
        seed.environment.context.insert(transaction)
        assertScreenSnapshots(of:
            AddTransactionView(transaction: transaction, accountSelection: AccountSelectionStore()) { _ in }
                .fixture(seed.environment)
        )
    }

    @Test func editIncome() throws {
        let seed = try seed()
        let transaction = ExpenseTracker.Transaction(
            amount: 350_000, date: Self.pastDate, type: .income,
            category: seed.categories[3], account: seed.accounts[0]
        )
        seed.environment.context.insert(transaction)
        assertScreenSnapshots(of:
            AddTransactionView(transaction: transaction, accountSelection: AccountSelectionStore()) { _ in }
                .fixture(seed.environment)
        )
    }

    @Test func editTransfer() throws {
        let seed = try seed()
        let transfer = try ExpenseTracker.Transaction(validating: TransactionDraft(
            amount: 25_000, date: Self.pastDate, fromAccount: seed.accounts[0], toAccount: seed.accounts[1]
        ))
        seed.environment.context.insert(transfer)
        assertScreenSnapshots(of:
            AddTransactionView(transaction: transfer, accountSelection: AccountSelectionStore()) { _ in }
                .fixture(seed.environment)
        )
    }

    @Test func addTransactionSaveError() throws {
        let seed = try seed()
        assertScreenSnapshots(of:
            AddTransactionView(viewModel: AddTransactionViewModel(accountSelection: AccountSelectionStore(), now: Self.now))
                .fixture(seed.environment)
                .saveErrorPreview()
        )
    }

    // MARK: - Sheets

    @Test func accountPicker() throws {
        let seed = try seed()
        assertScreenSnapshots(of:
            BrutalSheetLayout(title: AppString.accountSheetTitle) {
                AccountPickerSheetContent(selectedAccount: seed.accounts[0]) { _ in }
            }
            .fixture(seed.environment)
        )
    }

    @Test func datePicker() {
        var calendar = Calendar.current
        calendar.firstWeekday = 2
        let rules = TransactionDateRules(calendar: calendar, now: Self.now)
        let selected = calendar.date(byAdding: .day, value: -6, to: Self.now) ?? Self.now
        assertScreenSnapshots(of:
            BrutalSheetLayout(title: AppString.date, actionTitle: AppString.cancel) {
                DatePickerSheetContent(date: selected, rules: rules) { _ in }
            }
        )
    }

    @Test func categoryList() throws {
        let seed = try seed()
        let expense = seed.categories.filter { $0.type == .expense }
        let items = CategoryCarouselItems.make(from: expense, spending: [:], now: Self.now)
        assertScreenSnapshots(of:
            BrutalSheetLayout(title: AppString.categories) {
                CategoryListSheetContent(categories: items, selection: items.first?.id) { _ in }
            }
        )
    }

    // MARK: - Budgets

    @Test func budgets() {
        let environment = sampleEnvironment()
        let viewModel = BudgetsViewModel(limitStore: environment.limitStore, now: { Self.now })
        assertScreenSnapshots(of: BudgetsView(viewModel: viewModel).fixture(environment))
    }

    @Test func budgetsNoLimit() {
        let environment = sampleEnvironment()
        environment.limitStore.setLimit(nil)
        let viewModel = BudgetsViewModel(limitStore: environment.limitStore, now: { Self.now })
        assertScreenSnapshots(of: BudgetsView(viewModel: viewModel).fixture(environment))
    }

    @Test func budgetsEmpty() {
        let environment = SnapshotEnvironment.make(.empty, now: Self.now)
        let viewModel = BudgetsViewModel(limitStore: environment.limitStore, now: { Self.now })
        assertScreenSnapshots(of: BudgetsView(viewModel: viewModel).fixture(environment))
    }

    @Test func monthlyLimit() {
        let environment = sampleEnvironment()
        let viewModel = MonthlyLimitViewModel(limitStore: environment.limitStore, now: { Self.now })
        assertScreenSnapshots(of:
            BrutalSheetLayout(title: AppString.monthlyLimitTitle, actionTitle: AppString.cancel) {
                MonthlyLimitView(viewModel: viewModel)
            }
            .fixture(environment)
        )
    }

    @Test func monthlyLimitEmpty() {
        let environment = SnapshotEnvironment.make(.empty, now: Self.now)
        let viewModel = MonthlyLimitViewModel(limitStore: environment.limitStore, now: { Self.now })
        assertScreenSnapshots(of:
            BrutalSheetLayout(title: AppString.monthlyLimitTitle, actionTitle: AppString.cancel) {
                MonthlyLimitView(viewModel: viewModel)
            }
            .fixture(environment)
        )
    }

    private func addBudgetViewModel(_ environment: FixtureEnvironment, filled: Bool) -> AddBudgetViewModel {
        let categories = (try? environment.context.fetch(FetchDescriptor<ExpenseTracker.Category>(sortBy: [SortDescriptor(\.name)]))) ?? []
        let viewModel = AddBudgetViewModel(
            categories: categories,
            budgetPlans: [],
            transactions: (try? environment.context.fetch(FetchDescriptor<ExpenseTracker.Transaction>())) ?? [],
            limit: environment.limitStore.limit,
            now: Self.now
        )
        if filled {
            viewModel.selectedCategoryID = viewModel.carouselItems.first?.id
            viewModel.selectPreset(45_000)
        }
        return viewModel
    }

    @Test func addBudget() {
        let environment = sampleEnvironment()
        assertScreenSnapshots(of: AddBudgetView(viewModel: addBudgetViewModel(environment, filled: false)).fixture(environment))
    }

    @Test func addBudgetFilled() {
        let environment = sampleEnvironment()
        assertScreenSnapshots(of: AddBudgetView(viewModel: addBudgetViewModel(environment, filled: true)).fixture(environment))
    }

    @Test func addBudgetSaveError() {
        let environment = sampleEnvironment()
        assertScreenSnapshots(of:
            AddBudgetView(viewModel: addBudgetViewModel(environment, filled: true))
                .fixture(environment)
                .saveErrorPreview()
        )
    }

    // MARK: - Categories

    @Test func categoriesExpense() throws {
        assertScreenSnapshots(of: NavigationStack { CategoriesListView() }.fixture(try seed().environment))
    }

    @Test func categoriesIncome() throws {
        assertScreenSnapshots(of: NavigationStack { CategoriesListView(initialType: .income) }.fixture(try seed().environment))
    }

    @Test func categoriesEditing() throws {
        assertScreenSnapshots(of: NavigationStack { CategoriesListView(isEditing: true) }.fixture(try seed().environment))
    }

    @Test func categoriesEmpty() throws {
        assertScreenSnapshots(of: NavigationStack { CategoriesListView() }.fixture(try seed(empty: true).environment))
    }

    @Test func addCategory() throws {
        assertScreenSnapshots(of: AddEditCategoryView().fixture(try seed(empty: true).environment))
    }

    @Test func editCategory() throws {
        let seed = try seed()
        assertScreenSnapshots(of: AddEditCategoryView(category: seed.categories[1]).fixture(seed.environment))
    }

    @Test func addCategorySaveError() throws {
        assertScreenSnapshots(of: AddEditCategoryView().fixture(try seed(empty: true).environment).saveErrorPreview())
    }

    // MARK: - Settings

    @Test func settings() {
        let environment = sampleEnvironment()
        assertScreenSnapshots(of: NavigationStack { SettingsView(limitStore: environment.limitStore) }.fixture(environment))
    }

    @Test func help() {
        assertScreenSnapshots(of: HelpSupportView())
    }

    @Test func helpExpanded() {
        assertScreenSnapshots(of: HelpSupportView(expandedFAQ: FAQItem.all.first?.id))
    }

    @Test func privacyPolicy() {
        assertScreenSnapshots(of: LegalDocumentView(document: .privacyPolicy))
    }

    @Test func termsOfService() {
        assertScreenSnapshots(of: LegalDocumentView(document: .termsOfService))
    }

    // MARK: - App

    @Test func onboarding() {
        let defaults = UserDefaults(suiteName: "snapshot.onboarding.\(UUID().uuidString)") ?? .standard
        assertScreenSnapshots(of: OnboardingView(store: OnboardingStore(defaults: defaults)))
    }

    @Test func dataUnavailable() {
        assertScreenSnapshots(of: DataUnavailableView())
    }
}

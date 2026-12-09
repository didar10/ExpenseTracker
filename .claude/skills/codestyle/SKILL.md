---
name: codestyle
description: Соглашения кода ExpenseTracker (SwiftUI, iOS 17+, MVVM, SwiftData) — структура фичи, @Observable ViewModel, репозитории через Environment, токены DS, AppString/AppImage/AccessibilityID, превью и DEBUG-код. Используй при написании или изменении любого Swift-кода в этом проекте, при ревью и при создании новой фичи.
---

# Code Style — ExpenseTracker

CLAUDE.md главнее этого файла. Здесь — как это выглядит в коде.

## Структура фичи

```
Features/<Фича>/
  View/<Фича>View.swift
  ViewModel/<Фича>ViewModel.swift
  Models/        — структуры экрана (не SwiftData)
  Components/    — subview этой фичи
```

Модели SwiftData — `Data/Model`, репозитории — `Data/Repository`, общие компоненты — `DesignSystem/Components`.
Проект на `PBXFileSystemSynchronizedRootGroup`: добавленный или удаленный файл не требует правки pbxproj.

## ViewModel

- Новый код: `@MainActor @Observable final class`. View держит ее в `@State`.
  `ObservableObject` остался в Dashboard, AccountForm и AddTransaction — не переводить без задачи.
- У экрана два init: `init(<зависимости>)` создает ViewModel, `init(viewModel:)` — для тестов и превью.
- Даты: «сегодня» передается параметром (`now: Date = .now` или `now: () -> Date`), не `Date()` внутри — иначе снапшоты устаревают.
- ViewModel не создает зависимости сама. Хранилища (`MonthlyLimitStore`, `AccountSelectionStore`) — через init.
- Данные: View читает `@Environment(\.repositories)` и передает репозиторий в метод: `viewModel.confirmDelete(using: repositories.budgets)`.
- Ошибка сохранения — `showingSaveError` во ViewModel и `.saveErrorAlert(isPresented:)` во View.

## Вид — только DS

| Что | Чем |
|---|---|
| Цвет | `DS.Color.*`, `DS.CategoryColor`, `DS.AccountColor` |
| Шрифт | `DS.Font.*` (Unbounded — заголовки и крупные суммы, JetBrains Mono — суммы в списках) |
| Иконка SF Symbols | `.dsIcon(DS.Size.iconM)` — растет с Dynamic Type |
| Отступы | `DS.Spacing.*` (xxs 2 … xxxl 28) |
| Радиусы | `DS.Radius.control / card / tabBar / tile / dialog / sheet` |
| Размеры экрана | `DS.<Экран>.*` в `DesignSystem/Tokens/DS+<Экран>.swift` |
| Метка раздела | `.dsLabel()` |
| Обводка | `.brutalBorder(radius:)` |
| Тень | `.hardShadow()` — только главные действия (см. CLAUDE.md) |
| Кнопка | `.pressIntoShadow(.primary / .danger / .dangerFilled)` у главных действий, иначе `.outlineClick` / `.outlineClickSegment` / `.outlineClickDanger` |
| Лист | `.brutalSheet` + `BrutalSheetLayout`; алерт — `.brutalAlert`; меню — `.brutalMenu` |
| Анимация | `DS.Motion.*`; при `accessibilityReduceMotion` — `nil` или прозрачность |

Нужного значения нет — добавь токен в `DS+<Экран>.swift` с комментарием, откуда он (HTML макета).
Приватные `enum Metrics`/`Constants` с размерами во View не заводить.

## Ресурсы и строки

- Строки — `AppString.*` → `UI/Resources/Localizable.strings`. Литералов в View нет.
- Изображения — `AppImage.*`; иконки DS — `DS.Icon.*`.
- Идентификаторы UI-тестов — `AccessibilityID.*`, на самой кнопке, а не на обертке.
- Отладочные строки — `String(localized:table: Debug.table)` под `#if DEBUG`, ключи в `Debug.strings` (исключен из Release).
- Удаляя код, удали и его строки, иконки, токены и ассеты.

## Файл

Порядок секций: `// MARK: - Properties`, `Computed Properties`, `Init`, `Body`, `Actions`, `Private Methods`, `Previews`.
Subview — в `private extension <View>`. Bool — `is/has/shows…`. Без `!` — `guard let`/`if let`.

## Превью

- Весь блок превью — под `#if DEBUG ... #endif` (Fixture и галерея есть только в DEBUG).
- Каждое состояние (данные / пусто / ошибка …) — в светлой и темной теме, имя `"Пусто · темная"`.
- Данные — `FixtureEnvironment(.sample / .empty)` и `.fixture(environment)`.
- Ошибка поверх экрана — `.saveErrorPreview()`, другой оверлей — `.dsOverlayPreview { … }`.

## Доступность

Иконка-кнопка — `accessibilityLabel` на русском; текст — через `DS.Font` (relativeTo); выбранное — `.isSelected`.

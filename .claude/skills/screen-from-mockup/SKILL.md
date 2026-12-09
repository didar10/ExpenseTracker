---
name: screen-from-mockup
description: Порядок верстки или правки экрана ExpenseTracker по макетам Design/ — найти экран в Design/README.md, снять значения из HTML, перевести в токены DS, собрать из компонентов DesignSystem, добавить превью и снапшоты всех состояний, удалить старое. Используй, когда просят сверстать, переделать или поправить экран, лист, алерт или компонент «как в макете», или сравнить экран с макетом.
---

# Экран по макету

## 1. Найти макет

- Список экранов и состояний — `Design/README.md` (Main, MainEmpty, AddTransfer, …).
- `Design/screens/<Экран>.png` — как выглядит (2×, 390 pt ширина).
- `Design/html/<Экран>.html` — точные значения. Расходятся с PNG — верь HTML.
- Дизайн-система: `_Tokens`, `_Components`, `_TabBar`.
- Ссылки на холст в README — для людей, агенту недоступны.

Открой PNG (Read) и HTML **до** кода. Размеры не угадывай.

## 2. Перевести CSS в DS

| CSS | DS |
|---|---|
| `#F4F2EE / #FFFFFF / #111 / #6B6B70` | `DS.Color.bg / surface / ink / ink2` |
| `#FFD60A`, `#1B7F3B`, `#C4281C` | `DS.Color.accent / income / danger` |
| `border: 1.5px solid` | `.brutalBorder(radius:)` |
| `border-radius 12 / 14 / 16 / 22` | `DS.Radius.control / card / tabBar (tile) / sheet` |
| `box-shadow: 3px 3px 0` | `.hardShadow()` — только если это главное действие по CLAUDE.md |
| `font-family: Unbounded / JetBrains Mono / SF` | подходящий `DS.Font.*` по размеру и весу |
| `padding`, `gap` | `DS.Spacing.*`; нет шага — промежуточный `…Plus` или токен экрана |

Значение не ложится на шкалу — токен в `DesignSystem/Tokens/DS+<Экран>.swift` с комментарием `// <Экран>.html`.

## 3. Собрать из компонентов

Сначала ищи готовое в `DesignSystem/Components`:
Buttons (`PrimaryButton`, `IconButton`, стили `pressIntoShadow`/`outlineClick`),
Content (`Card`, `CategoryTile`, `TransactionRow`, `BrutalTextField`, `HatchPattern`),
Controls (`SegmentedSwitch`, `PeriodMenuSelector`, `AccountPill`, `MetaPill`, `CalculatorKeypad`, `CategoryCarousel`, `PresetChips`, `ProgressBar`, `BrutalToggle`, `ColorSwatchGrid`),
Overlays (`brutalSheet` + `BrutalSheetLayout`, `brutalAlert`, `brutalMenu`), `FloatingTabBar`.
Витрина всего — `DSCatalogView` (DEBUG, Настройки → Отладка).

Новый общий элемент — в `DesignSystem/Components`, с превью. Одноразовый — в `Features/<Фича>/Components`.

Показ экрана: лист — `brutalSheet`; экран со своей кнопкой «назад» — `fullScreenCover` + `.presentationBackground(DS.Color.bg)`.

## 4. Состояния

Для каждого состояния из README (данные, пусто, ошибка, редактирование, …):
- `#Preview` в светлой и темной теме (см. скилл codestyle);
- снапшот в `ExpenseTrackerTests/FeatureSnapshotTests.swift` (см. скилл verify) — если экран не берет дату из `Date()` внутри.

Проверь iPhone SE (375×667): длинные суммы — `lineLimit(1)` + `minimumScaleFactor`, текст не обрезан.

## 5. Доступность и движение

`accessibilityLabel` у иконок-кнопок, `.isHeader` у заголовка, `.isSelected` у выбранного,
Dynamic Type через `DS.Font` и `.dsIcon`, анимации — `DS.Motion.*` с учетом `accessibilityReduceMotion`.

## 6. Убрать старое

В том же изменении удали старые View, хелперы, строки `Localizable.strings`, иконки `AppImage`, токены и ассеты, которые больше не используются (`grep` по имени).

## 7. Проверить

Скилл verify: сборка, снапшоты экрана, сравнение снапшота iPhone 15 с `Design/screens/<Экран>.png`.
В ответе — список измененных и удаленных файлов.

---
name: verify
description: Проверка изменений ExpenseTracker — Debug/Release-сборка через xcodebuild, юнит-, снапшот- и UI-тесты, запись эталонов снапшотов, проверка, что отладочный код не попал в Release, и разбор упавших тестов через xcresult. Используй перед завершением любой задачи с кодом, когда просят собрать, прогнать тесты, перезаписать снапшоты или проверить Release.
---

# Проверка

Все команды — из корня репозитория. `DD` — DerivedData в scratchpad сессии,
`DEST='id=<симулятор>'` (`xcrun simctl list devices available`; обычно iPhone 17 Pro).

## Что запускать

| Изменение | Минимум |
|---|---|
| Любой код | Debug-сборка |
| View / DS | + снапшоты затронутых экранов |
| Логика, ViewModel | + юнит-тесты |
| Перед PR / по просьбе | всё: Release-сборка, все тесты |

UI-тесты — только по просьбе пользователя или перед PR: они долгие.

## Сборка

```sh
xcodebuild build -quiet -project ExpenseTracker.xcodeproj -scheme ExpenseTracker \
  -configuration Debug -destination "$DEST" -derivedDataPath "$DD" > build.log 2>&1; echo exit=$?
grep 'error:' build.log | grep -v 'exit code 0'
```

- `error: the following command failed with exit code 0` — шум, смотри `exit=`.
- Известные предупреждения (не наши): `UIDeviceFamily` в Info.plist, `appendInterpolation` в CalculatorKeypad, `reduceMotion` в Sendable-замыкании AmountHeaderView.
- Ошибки SourceKit «Cannot find 'DS' in scope» в редакторе — ложные, верь xcodebuild.

## Тесты

```sh
xcodebuild test -quiet -project ExpenseTracker.xcodeproj -scheme ExpenseTracker \
  -destination "$DEST" -derivedDataPath "$DD" [-only-testing:ExpenseTrackerTests/<Suite>] > test.log 2>&1
grep -A30 'Failing tests' test.log
```

Под нагрузкой UI-тесты могут не стартовать десятки минут — запускай в фоне и сообщай, если не дождался.

## Снапшоты

- Хелпер `assertScreenSnapshots(of:)` (`ExpenseTrackerTests/Support/ScreenSnapshot.swift`) снимает iPhone 15 и SE × светлая/темная.
  Эталоны — `ExpenseTrackerTests/__Snapshots__/<Файл>/<тест>.<устройство>-<тема>.png`.
- Данные — `SnapshotEnvironment.make(.sample / .empty, now:)`, не `FixtureEnvironment(...)`:
  иначе контейнер SwiftData освобождается раньше отложенного `.task` и процесс тестов падает.
- «Сегодня» — фиксированная дата (`FeatureSnapshotTests.now`), через `now:` ViewModel. Экраны с `Date()` внутри не снимать.
- Мигание курсора и появление онбординга хелпер замораживает (`isMotionFrozen`). Новая анимация с таймером — тоже проверять этот флаг.
- Алерты (fullScreenCover) в снимок не попадают: `.saveErrorPreview()` / `.dsOverlayPreview { … }`.
- Записать эталоны: `TEST_RUNNER_SNAPSHOT_TESTING_RECORD=all xcodebuild test …` (тесты «падают» — это запись),
  затем прогнать без переменной **дважды** — оба раза зеленые, иначе кадр нестабилен.
- Посмотри новые эталоны глазами (Read PNG) и сравни iPhone 15 с `Design/screens/<Экран>.png`.

## Release и DEBUG

```sh
xcodebuild build … -configuration Release …
APP="$DD/Build/Products/Release-iphonesimulator/ExpenseTracker.app"
for w in Fixture DSCatalogView DSPreviewGallery saveErrorPreview debug_section ds_catalog; do
  echo "$w: $( (strings -a "$APP/ExpenseTracker"; plutil -p "$APP/Localizable.strings") | grep -c "$w")"; done
ls "$APP" | grep Debug.strings   # должно быть пусто
```

Все счетчики — 0. Превью, фикстуры, витрина токенов и отладочные строки — только под `#if DEBUG`.

## Разбор падения

```sh
R=$(ls -td "$DD"/Logs/Test/*.xcresult | head -1)
xcrun xcresulttool get test-results tests --path "$R"        # сообщения об ошибках
xcrun xcresulttool export attachments --path "$R" --output-path att   # скриншоты, иерархия UI
```

- Снапшот: актуальный кадр лежит рядом с путем из сообщения `@+`.
- UI-тест: смотри «App UI hierarchy» — идентификатор мог оказаться на обертке, а не на кнопке.
- UI-тесты зависят от состояния симулятора (период главной, лимит, данные запоминаются) — тест должен сам приводить экран в нужное состояние.
- Падение процесса: `~/Library/Logs/DiagnosticReports/ExpenseTracker-*.ips`.

## Отчет

Пиши как есть: что запускал, что зеленое, что не запускалось и почему. Упавшее — с причиной.

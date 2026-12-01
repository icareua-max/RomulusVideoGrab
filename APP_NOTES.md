# VideoGrab — Romulus Augustus Lab

Новая версия приложения, написанная с нуля на SwiftUI.

**Производитель (короткий бренд):** Romulus Augustus Lab  
**Полное название:** Лаборатория «Принцепс Рима и Константинополя благословенный Ромул Август»

```
Лаборатория «Принцепс Рима и Константинополя благословенный Ромул Август»
Romulus Augustus Lab · VideoGrab · v1.0
```

## Что изменилось по сравнению со старой версией

1. **Честная индикация процесса.**
   - В состоянии ожидания показывается время ожидания в секундах и пояснение,
     что медленный CDN — это не зависание.
   - Как только идут данные: прогресс-бар, **загружено МБ / всего МБ**,
     **скорость** (МБ/с или КБ/с) и **оставшееся время**.
   - Состояния «Готово», «Ошибка», кнопки «Открыть файл» и «Повторить».
2. **7 языков интерфейса:** русский, английский, китайский (упрощённый),
   хинди, испанский, немецкий, французский. Выбор — меню «Язык» в окне,
   сохраняется между запусками.
3. **Новый дизайн:** мягкие пастельные градиенты, скруглённые карточки,
   крупные читаемые кнопки, SF Symbols, адаптивная вёрстка под размер окна.
4. **Режимы:** «Видео» с выбором качества (Лучшее / 2160p / 1080p / 720p /
   480p / 360p) и «MP3». Выбор папки назначения.
5. **Универсальная сборка:** x86_64 + arm64. Переиспользованы проверенные
   компоненты: yt-dlp 2026.11.23 (с увеличенными таймаутами), FFmpeg,
   whisper.cpp, Python 3.12, piper-tts.

## Исходный код

```
RomulusVideoGrab/Package.swift
RomulusVideoGrab/Sources/RomulusVideoGrab/App.swift
```

Сборка (машина с macOS 13+):

```bash
cd RomulusVideoGrab
swift build -c release --arch x86_64
swift build -c release --arch arm64
lipo -create .build/x86_64-apple-macosx/release/RomulusVideoGrab \
             .build/arm64-apple-macosx/release/RomulusVideoGrab \
             -output RomulusVideoGrab-universal
```

Приложение подписано ad-hoc (`codesign --force --deep -s -`).
При первом запуске: ПКМ → «Открыть» → «Открыть», либо

```bash
xattr -dr com.apple.quarantine "/Applications/VideoGrab.app"
```

## Важно про iPhone / iPad / Android

Собрать эти версии **на этой машине нельзя**: здесь нет iOS SDK (нужен полный
Xcode) и Android SDK (нужен Android Studio), а также аккаунтов разработчиков
для публикации в App Store / Google Play.

Что нужно для выпуска:

- **iOS / iPadOS:** Xcode, SwiftUI-TARGET с тем же `App.swift` (код уже
  адаптивен), Apple Developer Program (99 USD/год), App Store Connect,
  тестирование на симуляторе и реальных устройствах.
- **Android:** порт на Kotlin/Jetpack Compose или Kotlin Multiplatform;
  Android Studio + SDK, Google Play Console (разовый взнос).
- Для всех платформ придётся заново решить вопрос с поддержкой yt-dlp/FFmpeg
  (на iOS нельзя напрямую запускать сторонние бинарники — нужен отдельный движок или
  серверная обработка).

Это оформлено как отдельный этап, а не как часть текущей macOS-сборки.

## Лицензии третьих лиц

yt-dlp (Unlicense), FFmpeg (GPL v2), whisper.cpp (MIT), Python (PSF),
piper-tts (GPL-3.0), numpy (BSD-3-Clause), onnxruntime (MIT).

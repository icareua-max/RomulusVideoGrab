# VideoGrab — Romulus Augustus Lab

**Лаборатория «Принцепс Рима и Константинополя благословенный Ромул Август»**  
`Romulus Augustus Lab · VideoGrab · v1.0`

🌐 **Страница проекта:** https://icareua-max.github.io/RomulusVideoGrab/  
📦 **Скачивание:** https://github.com/icareua-max/RomulusVideoGrab/releases/latest

VideoGrab — локальный инструмент для скачивания видео и MP3 со ссылкой. Вставь URL — файл появится в выбранной папке. Никаких аккаунтов, никакой отправки данных на наши серверы: программа работает через проверенный `yt-dlp` и `FFmpeg`.

---

## Готовые продукты

| Платформа | Файл | Что внутри |
|---|---|---|
| **macOS Intel (x86_64)** | `VideoGrab-Romulus-Augustus-Lab-1.0-Intel.dmg` | Нативная сборка под Intel, yt-dlp 2026.11.23, FFmpeg x64 |
| **macOS Apple Silicon (arm64)** | `VideoGrab-Romulus-Augustus-Lab-1.0-AppleSilicon.dmg` | Нативная сборка под M1/M2/M3/M4, yt-dlp 2026.11.23, FFmpeg arm64 |
| **Windows 8 / 10 / 11 (x64)** | `VideoGrab-Romulus-Augustus-Lab-1.0-Windows.zip` | Windows-порт на PowerShell + WinForms, yt-dlp.exe, ffmpeg.exe |

macOS-версия написана на SwiftUI с нуля; Windows-издание — полный порт с тем же интерфейсом и возможностями на PowerShell/WinForms (SwiftUI под Windows не работает).

---

## Почему это удобно

- **Честная индикация.** Пока сайт отвечает — видишь секунды ожидания и пояснение, что медленный CDN — не зависание. Когда пошли данные — прогресс-бар, **загружено МБ / всего МБ**, скорость и оставшееся время.
- **7 языков интерфейса:** русский, английский, китайский, хинди, испанский, немецкий, французский. Выбор сохраняется между запусками.
- **Видео и MP3.** Качество: Лучшее / 2160p / 1080p / 720p / 480p / 360p. Своя папка назначения.
- **Всё уже внутри.** Никаких `pip install`, Homebrew и отдельно скачанных бинарников — распаковал и работаешь.
- **Локально и приватно.** Никакие данные не отправляются на сервер разработчика.
- **Красивый интерфейс.** Мягкие градиенты, крупные кнопки, SF Symbols, адаптивная вёрстка.
- **Проверено.** Оба DMG прошли `hdiutil verify`, приложения подписаны ad-hoc, yt-dlp и FFmpeg запущены и проверены; PowerShell-скрипты проверены парсером PowerShell.

---

## Установка

### macOS (Intel или Apple Silicon)

Открой DMG и перетащи `VideoGrab.app` в «Программы». При первом запуске:

```sh
xattr -dr com.apple.quarantine "/Applications/VideoGrab.app"
```

или ПКМ → «Открыть» → «Открыть».

### Windows 8 / 10 / 11

Распакуй ZIP, дважды щёлкни `install.cmd` (или выполни `powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1`). Ярлык появится в меню «Пуск». Права администратора не нужны.

Если Windows блокирует архив после скачивания: ПКМ по ZIP → «Свойства» → «Разблокировать».

> **Подпись:** macOS-приложения подписаны ad-hoc (`codesign --force --deep --sign -`) — этого достаточно для локального запуска, но нет Developer ID и нотаризации, поэтому macOS может показывать предупреждение. Windows-издание не подписано кодом разработчика (сертификат отсутствует) — используйте «Разблокировать» и запуск через `install.cmd`.

---

## Поддержка систем

| Система | Статус |
|---|---|
| macOS 13+ Intel (x86_64) | ✅ Полностью |
| macOS 13+ Apple Silicon (arm64) | ✅ Полностью |
| Windows 11 / 10 x64 | ✅ Полностью |
| Windows 8 / 8.1 x64 | ✅ Поддерживается (нужен .NET Framework 4.x, обычно встроен) |

---

## Сборка из исходников (macOS)

```bash
cd RomulusVideoGrab
swift build -c release --arch x86_64
swift build -c release --arch arm64
lipo -create .build/x86_64-apple-macosx/release/RomulusVideoGrab \
             .build/arm64-apple-macosx/release/RomulusVideoGrab \
             -output RomulusVideoGrab-universal
```

---

## Приватность

Программа локальная: данные не отправляются на серверы Romulus Augustus Lab. Запросы к сайту видео выполняются напрямую через `yt-dlp`.

---

## Лицензии третьих лиц

- yt-dlp — Unlicense
- FFmpeg — GPL v2+ (сборки evermeet.cx для macOS и BtbN для Windows)
- whisper.cpp — MIT, Python — PSF, piper-tts — GPL-3.0, numpy — BSD-3-Clause, onnxruntime — MIT (ресурсы macOS-сборки)

Исходный код приложения — `Package.swift` и `Sources/RomulusVideoGrab/App.swift` в этом репозитории.

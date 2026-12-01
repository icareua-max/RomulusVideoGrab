import SwiftUI
import AppKit
import Foundation

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { false }
}

@main
struct RomulusVideoGrabApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.titleBar)
        .defaultSize(width: 720, height: 700)
    }
}

// MARK: - Language

enum Lang: String, CaseIterable, Identifiable {
    case ru, en, zh, hi, es, de, fr
    var id: String { rawValue }
    var nativeName: String {
        switch self {
        case .ru: return "Русский"
        case .en: return "English"
        case .zh: return "中文"
        case .hi: return "हिन्दी"
        case .es: return "Español"
        case .de: return "Deutsch"
        case .fr: return "Français"
        }
    }
}

enum LKey: String {
    case tagline, language, urlPlaceholder, paste, video, mp3, best
    case q2160, q1080, q720, q480, q360, download, folder
    case connecting, downloading, done, failed, speed, remaining
    case loaded, of, about, brandFull, brandShort, retry, openFile
    case ready, chooseFolder, footerNote, textModeNote, connectHint
}

let table: [LKey: [Lang: String]] = [
    .tagline: [.ru:"Вставьте ссылку — файл появится в «Загрузках»", .en:"Paste a link — the file lands in Downloads", .zh:"粘贴链接 — 文件将保存到“下载”文件夹", .hi:"लिंक चिपकाएँ — फ़ाइल डाउनलोड में दिखेगी", .es:"Pega un enlace — el archivo irá a Descargas", .de:"Link einfügen — die Datei landet in „Downloads“", .fr:"Collez un lien — le fichier arrivera dans Téléchargements"],
    .language: [.ru:"Язык", .en:"Language", .zh:"语言", .hi:"भाषा", .es:"Idioma", .de:"Sprache", .fr:"Langue"],
    .urlPlaceholder: [.ru:"https://ok.ru/video/… или YouTube", .en:"https://ok.ru/video/… or YouTube", .zh:"https://ok.ru/video/… 或 YouTube", .hi:"https://ok.ru/video/… या YouTube", .es:"https://ok.ru/video/… o YouTube", .de:"https://ok.ru/video/… oder YouTube", .fr:"https://ok.ru/video/… ou YouTube"],
    .paste: [.ru:"Вставить", .en:"Paste", .zh:"粘贴", .hi:"चिपकाएँ", .es:"Pegar", .de:"Einfügen", .fr:"Coller"],
    .video: [.ru:"Видео", .en:"Video", .zh:"视频", .hi:"वीडियो", .es:"Vídeo", .de:"Video", .fr:"Vidéo"],
    .mp3: [.ru:"MP3", .en:"MP3", .zh:"MP3", .hi:"MP3", .es:"MP3", .de:"MP3", .fr:"MP3"],
    .best: [.ru:"Лучшее", .en:"Best", .zh:"最佳", .hi:"सर्वश्रेष्ठ", .es:"Mejor", .de:"Beste", .fr:"Meilleur"],
    .q2160: [.ru:"2160p", .en:"2160p", .zh:"2160p", .hi:"2160p", .es:"2160p", .de:"2160p", .fr:"2160p"],
    .q1080: [.ru:"1080p", .en:"1080p", .zh:"1080p", .hi:"1080p", .es:"1080p", .de:"1080p", .fr:"1080p"],
    .q720: [.ru:"720p", .en:"720p", .zh:"720p", .hi:"720p", .es:"720p", .de:"720p", .fr:"720p"],
    .q480: [.ru:"480p", .en:"480p", .zh:"480p", .hi:"480p", .es:"480p", .de:"480p", .fr:"480p"],
    .q360: [.ru:"360p", .en:"360p", .zh:"360p", .hi:"360p", .es:"360p", .de:"360p", .fr:"360p"],
    .download: [.ru:"Скачать", .en:"Download", .zh:"下载", .hi:"डाउनलोड करें", .es:"Descargar", .de:"Herunterladen", .fr:"Télécharger"],
    .folder: [.ru:"Папка назначения", .en:"Destination folder", .zh:"保存文件夹", .hi:"गंतव्य फ़ोल्डर", .es:"Carpeta de destino", .de:"Zielordner", .fr:"Dossier de destination"],
    .connecting: [.ru:"Подключаюсь к сайту…", .en:"Connecting to the site…", .zh:"正在连接网站…", .hi:"साइट से कनेक्ट हो रहा है…", .es:"Conectando con el sitio…", .de:"Verbinde mit der Website…", .fr:"Connexion au site…"],
    .downloading: [.ru:"Скачивание", .en:"Downloading", .zh:"下载中", .hi:"डाउनलोड हो रहा है", .es:"Descargando", .de:"Wird heruntergeladen", .fr:"Téléchargement"],
    .done: [.ru:"Готово — файл в папке назначения", .en:"Done — the file is in the destination folder", .zh:"完成 — 文件已保存到目标文件夹", .hi:"पूर्ण — फ़ाइल गंतव्य फ़ोल्डर में है", .es:"Listo — el archivo está en la carpeta", .de:"Fertig — die Datei liegt im Zielordner", .fr:"Terminé — le fichier est dans le dossier"],
    .failed: [.ru:"Не удалось скачать", .en:"Download failed", .zh:"下载失败", .hi:"डाउनलोड विफल", .es:"Error al descargar", .de:"Download fehlgeschlagen", .fr:"Échec du téléchargement"],
    .speed: [.ru:"Скорость", .en:"Speed", .zh:"速度", .hi:"गति", .es:"Velocidad", .de:"Geschwindigkeit", .fr:"Vitesse"],
    .remaining: [.ru:"Осталось", .en:"Time left", .zh:"剩余时间", .hi:"शेष समय", .es:"Tiempo restante", .de:"Verbleibend", .fr:"Temps restant"],
    .loaded: [.ru:"Загружено", .en:"Downloaded", .zh:"已下载", .hi:"डाउनलोड किया गया", .es:"Descargado", .de:"Heruntergeladen", .fr:"Téléchargé"],
    .of: [.ru:"из", .en:"of", .zh:"/", .hi:"में से", .es:"de", .de:"von", .fr:"sur"],
    .about: [.ru:"О программе", .en:"About", .zh:"关于", .hi:"परिचय", .es:"Acerca de", .de:"Über", .fr:"À propos"],
    .brandFull: [.ru:"Лаборатория «Принцепс Рима и Константинополя благословенный Ромул Август»", .en:"Laboratory of «Princeps of Rome and Constantinople, the Blessed Romulus Augustus»", .zh:"“罗马与君士坦丁堡的元首、受祝福的罗慕路斯·奥古斯都”实验室", .hi:"「रोम और कुस्तुनतुनियाँ के प्रिन्सेप्स, धन्य रोमुलस ऑगस्टस」 प्रयोगशाला", .es:"Laboratorio «Príncipe de Roma y Constantinopla, el bendito Rómulo Augusto»", .de:"Laboratorium „Princeps von Rom und Konstantinopel, der gesegnete Romulus Augustus“", .fr:"Laboratoire « Princeps de Rome et de Constantinople, le bienheureux Romulus Auguste »"],
    .brandShort: [.ru:"Romulus Augustus Lab", .en:"Romulus Augustus Lab", .zh:"Romulus Augustus Lab", .hi:"Romulus Augustus Lab", .es:"Romulus Augustus Lab", .de:"Romulus Augustus Lab", .fr:"Romulus Augustus Lab"],
    .retry: [.ru:"Повторить", .en:"Retry", .zh:"重试", .hi:"पुनः प्रयास", .es:"Reintentar", .de:"Erneut versuchen", .fr:"Réessayer"],
    .openFile: [.ru:"Открыть файл", .en:"Open file", .zh:"打开文件", .hi:"फ़ाइल खोलें", .es:"Abrir archivo", .de:"Datei öffnen", .fr:"Ouvrir le fichier"],
    .ready: [.ru:"Готово к работе", .en:"Ready", .zh:"准备就绪", .hi:"तैयार", .es:"Listo", .de:"Bereit", .fr:"Prêt"],
    .chooseFolder: [.ru:"Выбрать…", .en:"Choose…", .zh:"选择…", .hi:"चुनें…", .es:"Elegir…", .de:"Wählen…", .fr:"Choisir…"],
    .footerNote: [.ru:"Локальный инструмент. Никакие данные не отправляются на сервер.", .en:"Local tool. No data is sent to any server.", .zh:"本地工具。不会向任何服务器发送数据。", .hi:"स्थानीय टूल। कोई डेटा सर्वर पर नहीं भेजा जाता।", .es:"Herramienta local. No se envían datos a ningún servidor.", .de:"Lokales Werkzeug. Es werden keine Daten an Server gesendet.", .fr:"Outil local. Aucune donnée n’est envoyée à un serveur."],
    .connectHint: [.ru:"Ожидание ответа сайта. Медленный CDN может отвечать минуту — это не зависание.", .en:"Waiting for the site. A slow CDN may take a minute — this is not a freeze.", .zh:"正在等待网站响应。慢速 CDN 可能需要一分钟 — 这不是卡死。", .hi:"साइट की प्रतिक्रिया की प्रतीक्षा है। धीरे CDN को एक मिनट लग सकता है — यह फ्रीज़ नहीं है।", .es:"Esperando al sitio. Un CDN lento puede tardar un minuto — no es un bloqueo.", .de:"Warten auf die Website. Ein langsames CDN braucht vielleicht eine Minute — kein Einfrieren.", .fr:"En attente du site. Un CDN lent peut prendre une minute — ce n’est pas un blocage."],
    .textModeNote: [.ru:"Текстовая обработка доступна в полной версии", .en:"Text mode is available in the full edition", .zh:"完整版提供文本模式", .hi:"टेक्स्ट मोड पूर्ण संस्करण में उपलब्ध है", .es:"El modo texto está disponible en la edición completa", .de:"Textmodus ist in der Vollversion verfügbar", .fr:"Le mode texte est disponible dans l’édition complète"]
]

func tr(_ key: LKey, _ lang: Lang) -> String {
    table[key]?[lang] ?? table[key]?[.en] ?? key.rawValue
}

// MARK: - Downloader

enum DState: Equatable {
    case idle, connecting, downloading, done, failed
}

final class Downloader: ObservableObject, @unchecked Sendable {
    @Published var state: DState = .idle
    @Published var downloaded: Int64 = 0
    @Published var total: Int64 = 0
    @Published var speed: Double = 0
    @Published var eta: Int = 0
    @Published var message: String = ""
    @Published var resultURL: URL?
    @Published var stateDate: Date = Date()

    private var task: Process?
    private var buffer = ""

    var progress: Double {
        guard total > 0 else { return 0 }
        return min(1, Double(downloaded) / Double(total))
    }

    func cancel() {
        task?.terminate()
        task = nil
        DispatchQueue.main.async { self.state = .idle; self.stateDate = Date() }
    }

    func start(url: String, quality: String, mode: Int, destination: URL, resourcePath: URL) {
        cancel()
        guard let yt = resourcePath.appendingPathComponent("yt-dlp.bin") as URL?,
              FileManager.default.isExecutableFile(atPath: yt.path) else {
            DispatchQueue.main.async {
                self.state = .failed
                self.stateDate = Date()
                self.message = "yt-dlp.bin not found"
            }
            return
        }

        let task = Process()
        task.executableURL = yt
        let out = Pipe()
        task.standardOutput = out
        task.standardError = out

        var args: [String] = [
            "--no-warnings", "--newline", "--no-playlist", "--ignore-config", "--no-mtime",
            "--progress-template", "download:PROG|%(progress.downloaded_bytes)s|%(progress.total_bytes)s|%(progress.total_bytes_estimate)s|%(progress.speed)s|%(progress.eta)s",
            "--print", "after_move:FILE|%(filepath)s",
            "--socket-timeout", "120", "--retries", "10", "--fragment-retries", "10",
            "--concurrent-fragments", "4"
        ]

        if mode == 1 {
            args += ["-f", "bestaudio/best", "-x", "--audio-format", "mp3", "--audio-quality", "0"]
        } else {
            args += ["-f", "bv*[vcodec^=avc1]+ba[ext=m4a]/bv*+ba/b"]
            if quality != "best" {
                args += ["-S", "res:\(quality),vcodec:h264"]
            }
            args += ["--merge-output-format", "mp4"]
        }

        let template = destination.appendingPathComponent("%(title).80s [%(id)s] %(resolution)s.%(ext)s").path
        args += ["-o", template, url]
        task.arguments = args

        buffer = ""
        out.fileHandleForReading.readabilityHandler = { [weak self] handle in
            let data = handle.availableData
            if data.isEmpty { return }
            let text = String(data: data, encoding: .utf8) ?? String(decoding: data, as: UTF8.self)
            self?.handle(text)
        }

        task.terminationHandler = { [weak self] p in
            let code = p.terminationStatus
            DispatchQueue.main.async {
                guard let self = self else { return }
                if code != 0 && self.state != .done {
                    self.state = .failed
                    self.stateDate = Date()
                    if self.message.isEmpty { self.message = "exit \(code)" }
                }
                out.fileHandleForReading.readabilityHandler = nil
                self.task = nil
            }
        }

        self.task = task
        DispatchQueue.main.async {
            self.state = .connecting
            self.stateDate = Date()
            self.downloaded = 0; self.total = 0; self.speed = 0; self.eta = 0
            self.message = ""; self.resultURL = nil
        }
        do { try task.run() } catch {
            DispatchQueue.main.async { self.state = .failed; self.message = error.localizedDescription }
        }
    }

    private func handle(_ chunk: String) {
        buffer += chunk
        var lines = buffer.components(separatedBy: CharacterSet.newlines)
        guard lines.count > 1 else { return }
        buffer = lines.removeLast()
        for raw in lines {
            let line = raw.trimmingCharacters(in: .whitespacesAndNewlines)
            if line.hasPrefix("PROG|") {
                let parts = line.split(separator: "|", omittingEmptySubsequences: false)
                guard parts.count >= 6 else { continue }
                let d = Int64(parts[1]) ?? 0
                let t1 = Int64(parts[2]) ?? 0
                let t2 = Int64(parts[3]) ?? 0
                let s = Double(parts[4]) ?? 0
                let e = Int(parts[5]) ?? 0
                DispatchQueue.main.async {
                    self.state = .downloading
                    self.stateDate = Date()
                    self.downloaded = d
                    self.total = t1 > 0 ? t1 : t2
                    self.speed = s
                    self.eta = e
                    self.message = ""
                }
            } else if line.hasPrefix("FILE|") {
                let path = String(line.dropFirst("FILE|".count))
                DispatchQueue.main.async {
                    self.state = .done
                    self.stateDate = Date()
                    self.resultURL = URL(fileURLWithPath: path)
                    self.message = ""
                }
            } else if !line.isEmpty && !line.hasPrefix("[") {
                DispatchQueue.main.async { self.message = line }
            }
        }
    }
}

// MARK: - Formatting

func humanBytes(_ b: Int64) -> String {
    if b <= 0 { return "0 MB" }
    let mb = Double(b) / 1_000_000
    if mb >= 1000 { return String(format: "%.2f GB", mb / 1000) }
    return String(format: "%.1f MB", mb)
}

func humanSpeed(_ s: Double) -> String {
    if s <= 0 { return "—" }
    let mb = s / 1_000_000
    if mb >= 1 { return String(format: "%.1f MB/s", mb) }
    return String(format: "%.0f KB/s", s / 1000)
}

func humanETA(_ sec: Int) -> String {
    if sec <= 0 { return "—" }
    if sec >= 3600 { return String(format: "%d:%02d:%02d", sec/3600, (sec%3600)/60, sec%60) }
    return String(format: "%02d:%02d", sec/60, sec%60)
}

// MARK: - Views

struct ContentView: View {
    @AppStorage("vg_lang") private var langRaw: String = "ru"
    @AppStorage("vg_destination") private var destinationPath: String = ""
    @StateObject private var dl = Downloader()
    @State private var urlText: String = ""
    @State private var quality: String = "1080"
    @State private var mode: Int = 0
    @State private var showAbout = false
    @State private var tick = Date()

    private var lang: Lang { Lang(rawValue: langRaw) ?? .ru }
    private var resourcePath: URL? {
        Bundle.main.resourceURL
    }

    private var destination: URL {
        if !destinationPath.isEmpty, let u = URL(string: destinationPath), FileManager.default.fileExists(atPath: u.path) { return u }
        return FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first
            ?? FileManager.default.homeDirectoryForCurrentUser
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red:0.94,green:0.95,blue:1.0),
                                    Color(red:0.98,green:0.93,blue:0.96)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    languageRow
                    urlCard
                    optionsCard
                    downloadButton
                    if dl.state != .idle { progressCard }
                    footer
                }
                .padding(26)
                .frame(maxWidth: 720, alignment: .leading)
            }
        }
        .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { tick = $0 }
        .sheet(isPresented: $showAbout) { aboutView }
        .frame(minWidth: 560, minHeight: 620)
    }

    private var header: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(colors:[.indigo,.purple], startPoint:.topLeading, endPoint:.bottomTrailing))
                    .frame(width: 58, height: 58)
                Image(systemName: "arrow.down.to.line")
                    .font(.system(size: 26, weight: .semibold))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text("VideoGrab").font(.system(size: 30, weight: .bold, design: .rounded))
                Text(tr(.tagline, lang)).font(.subheadline).foregroundStyle(.secondary)
            }
        }
    }

    private var languageRow: some View {
        HStack {
            Label(tr(.language, lang), systemImage: "globe")
                .font(.subheadline.weight(.medium)).foregroundStyle(.secondary)
            Spacer()
            Menu {
                ForEach(Lang.allCases) { l in
                    Button { langRaw = l.rawValue } label: {
                        if l == lang { Label(l.nativeName, systemImage: "checkmark") }
                        else { Text(l.nativeName) }
                    }
                }
            } label: {
                Text(lang.nativeName).font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 12).padding(.vertical, 6)
                    .background(.white.opacity(0.75), in: Capsule())
            }
        }
        .padding(14)
        .background(.white.opacity(0.6), in: RoundedRectangle(cornerRadius: 16))
    }

    private var urlCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "link").foregroundStyle(.secondary)
                TextField(tr(.urlPlaceholder, lang), text: $urlText)
                    .textFieldStyle(.plain)
                    .font(.body)
                if !urlText.isEmpty {
                    Button { urlText = "" } label: {
                        Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary)
                    }.buttonStyle(.plain)
                }
                Button(tr(.paste, lang)) {
                    if let s = NSPasteboard.general.string(forType: .string) { urlText = s }
                }
                .buttonStyle(.bordered)
            }
            .padding(12)
            .background(.white, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var optionsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Picker("", selection: $mode) {
                Text(tr(.video, lang)).tag(0)
                Text(tr(.mp3, lang)).tag(1)
            }
            .pickerStyle(.segmented)
            .disabled(dl.state == .downloading || dl.state == .connecting)

            if mode == 0 {
                let items = ["best","2160","1080","720","480","360"]
                HStack(spacing: 8) {
                    ForEach(items, id: \.self) { q in
                        qualityButton(q: q, items: items)
                    }
                }
            }

            HStack {
                Label(tr(.folder, lang), systemImage: "folder")
                    .font(.subheadline).foregroundStyle(.secondary)
                Spacer()
                Text(destination.lastPathComponent).font(.subheadline.weight(.medium))
                Button(tr(.chooseFolder, lang)) { chooseFolder() }
                    .buttonStyle(.bordered)
            }
        }
        .padding(14)
        .background(.white.opacity(0.7), in: RoundedRectangle(cornerRadius: 16))
    }

    private func qualityButton(q: String, items: [String]) -> some View {
        let label = q == "best" ? tr(.best, lang) : q + "p"
        return Group {
            if quality == q {
                Button { quality = q } label: {
                    Text(label).font(.subheadline.weight(.semibold)).frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            } else {
                Button { quality = q } label: {
                    Text(label).font(.subheadline.weight(.semibold)).frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
        }
        .disabled(dl.state == .downloading || dl.state == .connecting)
    }

    private var downloadButton: some View {
        HStack(spacing: 10) {
            if dl.state == .downloading || dl.state == .connecting {
                Button(role: .destructive) { dl.cancel() } label: {
                    Label("Stop", systemImage: "stop.circle")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            } else {
                Button {
                    guard let r = resourcePath else { return }
                    dl.start(url: urlText, quality: quality, mode: mode,
                             destination: destination, resourcePath: r)
                } label: {
                    Label(tr(.download, lang), systemImage: "arrow.down.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(urlText.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }

    private var progressCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label(progressTitle + (dl.state == .connecting ? " · \(max(0, Int(tick.timeIntervalSince(dl.stateDate)))) s" : ""), systemImage: progressIcon)
                    .font(.headline)
                Spacer()
                if dl.state == .done, let u = dl.resultURL {
                    Button(tr(.openFile, lang)) { NSWorkspace.shared.open(u) }
                        .buttonStyle(.bordered)
                }
                if dl.state == .failed {
                    Button(tr(.retry, lang)) {
                        guard let r = resourcePath else { return }
                        dl.start(url: urlText, quality: quality, mode: mode,
                                 destination: destination, resourcePath: r)
                    }.buttonStyle(.bordered)
                }
            }

            if dl.state == .connecting {
                Text(tr(.connectHint, lang)).font(.caption).foregroundStyle(.secondary)
            }
            if dl.state == .downloading {
                ProgressView(value: dl.progress)
                    .progressViewStyle(.linear)
                    .tint(.indigo)
                HStack(spacing: 18) {
                    stat(title: tr(.loaded, lang),
                         value: "\(humanBytes(dl.downloaded)) \(tr(.of, lang)) \(humanBytes(dl.total))")
                    stat(title: tr(.speed, lang), value: humanSpeed(dl.speed))
                    stat(title: tr(.remaining, lang), value: humanETA(dl.eta))
                }
            }
            if !dl.message.isEmpty {
                Text(dl.message).font(.caption).foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.indigo.opacity(0.15)))
    }

    private func stat(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.subheadline.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var progressTitle: String {
        switch dl.state {
        case .connecting: return tr(.connecting, lang)
        case .downloading: return tr(.downloading, lang)
        case .done: return tr(.done, lang)
        case .failed: return tr(.failed, lang)
        case .idle: return tr(.ready, lang)
        }
    }

    private var progressIcon: String {
        switch dl.state {
        case .connecting: return "network"
        case .downloading: return "arrow.down.to.line"
        case .done: return "checkmark.circle.fill"
        case .failed: return "exclamationmark.triangle.fill"
        case .idle: return "circle"
        }
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(tr(.brandShort, lang)).font(.caption.weight(.semibold)).foregroundStyle(.indigo)
            Text(tr(.footerNote, lang)).font(.caption2).foregroundStyle(.secondary)
            Button(tr(.about, lang)) { showAbout = true }
                .font(.caption)
                .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.top, 6)
    }

    private var aboutView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(tr(.brandShort, lang)).font(.title2.bold())
            Text(tr(.brandFull, lang)).font(.body)
            Text("VideoGrab · Romulus Augustus Lab · v1.0")
                .font(.caption).foregroundStyle(.secondary)
            Spacer()
        }
        .padding(24)
        .frame(width: 420, height: 240)
    }

    private func chooseFolder() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.begin { reply in
            if reply == .OK, let u = panel.url {
                destinationPath = u.path
            }
        }
    }
}

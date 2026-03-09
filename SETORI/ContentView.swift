import Vision
import SwiftUI
import AppKit
import PDFKit
import UniformTypeIdentifiers

// MARK: - モデル
struct SongLine: Identifiable {
    let id = UUID()
    var text: String
    var isSelected: Bool = true
}

// MARK: - ContentView
struct ContentView: View {

    @AppStorage("selectedOCRLanguage") private var selectedOCRLanguage: String = "ja-JP"

    @State private var playlistName: String = ""
    @State private var songList: String = ""
    @State private var libraryArtistName: String = ""
    @State private var statusMessage: String = ""
    @State private var extractedLines: [SongLine] = []
    @State private var showLineSelector: Bool = false
    @State private var droppedImage: NSImage?
    @State private var showHelp: Bool = false
    @State private var showSetlistSearch: Bool = false

    private var language: String { selectedOCRLanguage == "ja-JP" ? "ja" : "en" }
    private var ocrLanguages: [String] { [selectedOCRLanguage] }

    /// UI言語。日本語/英語のみ対応。OCR言語はselectedOCRLanguageで制御。
    private func loc(_ ja: String, _ en: String) -> String {
        language == "ja" ? ja : en
    }

    let availableOCRLanguages: [(code: String, label: String)] = [
        ("ja-JP", "🇯🇵 日本語"),
        ("en-US", "🇺🇸 English"),
        ("ko-KR", "🇰🇷 한국어"),
        ("zh-Hans", "🇨🇳 中文（簡体）"),
        ("zh-Hant", "🇹🇼 中文（繁体）"),
        ("fr-FR", "🇫🇷 Français"),
        ("de-DE", "🇩🇪 Deutsch"),
        ("es-ES", "🇪🇸 Español"),
        ("it-IT", "🇮🇹 Italiano"),
        ("pt-BR", "🇧🇷 Português"),
        ("ru-RU", "🇷🇺 Русский"),
        ("ar-SA", "🇸🇦 العربية"),
        ("th-TH", "🇹🇭 ภาษาไทย"),
        ("vi-VN", "🇻🇳 Tiếng Việt"),
        ("uk-UA", "🇺🇦 Українська")
    ]

    var body: some View {
        VStack(spacing: 20) {

            // MARK: - ヘッダー
            VStack(spacing: 12) {
                Text("SETORI")
                    .font(.system(size: 48, weight: .bold))

                HStack(alignment: .top) {
                    // OCR言語プルダウン（UI表記はJP/ENのみ）
                    VStack(alignment: .leading, spacing: 2) {
                        Picker("", selection: $selectedOCRLanguage) {
                            ForEach(availableOCRLanguages, id: \.code) { lang in
                                Text(lang.label).tag(lang.code)
                            }
                        }
                        .labelsHidden() // Mac特有の左余白（ラベル用）を削除
                        .pickerStyle(.menu)
                        .frame(width: 150)
                        .offset(x: -6) // Mac特有のPicker左余白を相殺
                        
                        Text(loc("OCR言語", "OCR Language"))
                            .font(.system(size: 9))
                            .foregroundColor(.secondary)
                    }

                    Spacer(minLength: 0)

                    // ヘルプボタン
                    Button("❓") { showHelp = true }
                        .buttonStyle(.bordered)
                        .font(.caption)
                }
                .frame(width: 400)
            }
            
            // MARK: - Drop / Crop Area
            if let image = droppedImage {
                VStack(alignment: .leading, spacing: 4) {
                    Text(loc("読み取り範囲を赤枠でドラッグして選択",
                             "Drag to draw a red box around the area to read"))
                        .font(.caption)
                        .foregroundColor(.secondary)
                    ImageCropView(image: image) { croppedImage in
                        droppedImage = nil
                        runOCR(on: croppedImage)
                    }
                    .frame(width: 600, height: 750)

                    Button(loc("✕ キャンセル", "✕ Cancel")) {
                        droppedImage = nil
                        statusMessage = ""
                    }
                    .font(.caption)
                }
            } else {
                VStack(spacing: 8) {
                    VStack {
                        Text(loc("PDF / JPG / PNG をここにドラッグ\nまたは曲リストに直接入力",
                                 "Drag PDF / JPG / PNG here\nor type songs directly"))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, minHeight: 100)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                    .onDrop(of: [UTType.fileURL.identifier], isTargeted: nil) { providers in
                        handleFileDrop(providers: providers)
                    }
                    .frame(maxWidth: 400)

                    // Setlist.fm検索ボタン
                    Button {
                        showSetlistSearch = true
                    } label: {
                        Label(loc("Setlist.fmで検索", "Search Setlist.fm"),
                              systemImage: "magnifyingglass")
                            .font(.subheadline)
                    }
                    .buttonStyle(.bordered)
                }
            }

            // MARK: - 行選択パネル
            if showLineSelector && !extractedLines.isEmpty {
                LineSelectorView(lines: $extractedLines, language: language, onConfirm: applySelectedLines)
                    .frame(maxWidth: 400, maxHeight: 250)
            }

            // 曲リスト
            VStack(alignment: .leading) {
                Text(loc("曲リスト（1行1曲）", "Song List (one per line)"))
                TextEditor(text: $songList)
                    .frame(height: 150)
                    .border(Color.gray.opacity(0.3))
            }
            .frame(maxWidth: 400)

            // プレイリスト名
            VStack(alignment: .leading) {
                Text(loc("プレイリスト名", "Playlist Name"))
                TextField(loc("例: My Playlist", "e.g. My Playlist"), text: $playlistName)
                    .textFieldStyle(.roundedBorder)
            }
            .frame(maxWidth: 400)

            // アーティスト絞り込み
            VStack(alignment: .leading) {
                Text(loc("ライブラリ検索アーティスト（任意）", "Filter by Artist (optional)"))
                TextField(loc("空欄なら全曲検索", "Leave blank to search all"), text: $libraryArtistName)
                    .textFieldStyle(.roundedBorder)
            }
            .frame(maxWidth: 400)

            Button(loc("🎵 プレイリスト作成", "🎵 Create Playlist")) {
                createPlaylist()
            }
            .buttonStyle(.borderedProminent)

            Text(statusMessage)
                .foregroundColor(.gray)
                .frame(maxWidth: 400)

            // MARK: - フッターリンク
            HStack(spacing: 16) {
                Link(destination: URL(string: "https://ishii-masayuki.com")!) {
                    Label("ishii-masayuki.com", systemImage: "globe")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.accentColor.opacity(0.1))
                        .cornerRadius(6)
                }
                Link(destination: URL(string: "https://buymeacoffee.com/masayukiishii")!) {
                    Label("Buy Me a Coffee", systemImage: "cup.and.saucer.fill")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.yellow.opacity(0.2))
                        .cornerRadius(6)
                }
            }
            .frame(maxWidth: 400)

        } // VStack
        .padding(40)
        .frame(width: droppedImage != nil ? 750 : 500)
        .sheet(isPresented: $showHelp) {
            HelpView(language: language)
        }
        .sheet(isPresented: $showSetlistSearch) {
            SetlistSearchView(language: language) { songs in
                showExtractedLines(songs)
                statusMessage = loc("Setlist.fmから\(songs.count)曲を取得しました",
                                    "Fetched \(songs.count) songs from Setlist.fm")
            }
        }
    } // body

    // MARK: - 選択確定

    private func applySelectedLines() {
        songList = extractedLines
            .filter { $0.isSelected }
            .map { $0.text }
            .joined(separator: "\n")
        showLineSelector = false
        statusMessage = loc("曲リストを確定しました", "Song list confirmed")
    }

    private func showExtractedLines(_ lines: [String]) {
        let filtered = lines
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        extractedLines = filtered.map { SongLine(text: $0) }
        showLineSelector = true
    }

    // MARK: - Drop

    func handleFileDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        provider.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { item, _ in
            guard let data = item as? Data,
                  let url = NSURL(absoluteURLWithDataRepresentation: data, relativeTo: nil) as URL?
            else { return }
            DispatchQueue.main.async { routeByExtension(url) }
        }
        return true
    }

    private func routeByExtension(_ url: URL) {
        guard let data = try? Data(contentsOf: url) else {
            statusMessage = loc("ファイル読み込み失敗", "Failed to load file")
            return
        }
        if data.starts(with: [0x25, 0x50, 0x44, 0x46]) { convertPDFToImage(url: url); return }
        if data.starts(with: [0x89, 0x50, 0x4E, 0x47]) || data.starts(with: [0xFF, 0xD8]) {
            if let image = NSImage(contentsOf: url) {
                droppedImage = image
                statusMessage = loc("範囲をドラッグで選択してください", "Drag to select the area")
            }
            return
        }
        statusMessage = loc("対応していないファイル形式です", "Unsupported file format")
    }

    // MARK: - PDF → 画像変換

    private func convertPDFToImage(url: URL) {
        guard let pdf = PDFDocument(url: url) else {
            statusMessage = loc("PDF読み込み失敗", "Failed to load PDF")
            return
        }
        var pageImages: [CGImage] = []
        for i in 0..<pdf.pageCount {
            guard let page = pdf.page(at: i),
                  let cgImage = renderPDFPageToImage(page) else { continue }
            pageImages.append(cgImage)
        }
        guard !pageImages.isEmpty else {
            statusMessage = loc("PDF変換失敗", "PDF conversion failed")
            return
        }
        droppedImage = combineImagesVertically(pageImages)
        statusMessage = loc("PDF変換完了。範囲をドラッグで選択してください",
                            "PDF converted. Drag to select the area")
    }

    private func renderPDFPageToImage(_ page: PDFPage) -> CGImage? {
        let scale: CGFloat = 2.0
        let pageRect = page.bounds(for: .mediaBox)
        let width = Int(pageRect.width * scale)
        let height = Int(pageRect.height * scale)
        guard width > 0, height > 0 else { return nil }
        guard let rep = NSBitmapImageRep(
            bitmapDataPlanes: nil,
            pixelsWide: width,
            pixelsHigh: height,
            bitsPerSample: 8,
            samplesPerPixel: 4,
            hasAlpha: true,
            isPlanar: false,
            colorSpaceName: .deviceRGB,
            bytesPerRow: 0,
            bitsPerPixel: 0
        ) else { return nil }
        guard let context = NSGraphicsContext(bitmapImageRep: rep) else { return nil }
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = context
        let ctx = context.cgContext
        ctx.setFillColor(NSColor.white.cgColor)
        ctx.fill(CGRect(x: 0, y: 0, width: width, height: height))
        ctx.scaleBy(x: scale, y: scale)
        page.draw(with: .mediaBox, to: ctx)
        NSGraphicsContext.restoreGraphicsState()
        return rep.cgImage
    }

    private func combineImagesVertically(_ images: [CGImage]) -> NSImage {
        let totalWidth = images.map { $0.width }.max() ?? 0
        let totalHeight = images.map { $0.height }.reduce(0, +)
        let result = NSImage(size: NSSize(width: totalWidth, height: totalHeight))
        result.lockFocus()
        var y = totalHeight
        for img in images {
            y -= img.height
            let rect = NSRect(x: 0, y: y, width: img.width, height: img.height)
            NSImage(cgImage: img, size: .zero).draw(in: rect)
        }
        result.unlockFocus()
        return result
    }

    // MARK: - OCR

    private func runOCR(on cgImage: CGImage) {
        statusMessage = loc("OCR処理中...", "Processing OCR...")
        let request = VNRecognizeTextRequest { req, _ in
            guard let obs = req.results as? [VNRecognizedTextObservation] else { return }
            let lines = obs.sorted { $0.boundingBox.midY > $1.boundingBox.midY }
                .compactMap { $0.topCandidates(1).first?.string }
            DispatchQueue.main.async {
                self.showExtractedLines(lines)
                self.statusMessage = self.loc("OCR完了。使用する行を選択してください",
                                              "OCR complete. Select the lines to use")
            }
        }
        request.recognitionLevel = .accurate
        request.recognitionLanguages = ocrLanguages
        try? VNImageRequestHandler(cgImage: cgImage).perform([request])
    }

    // MARK: - プレイリスト作成

    private func executeAppleScript(_ script: String) {
        var error: NSDictionary?
        if let appleScript = NSAppleScript(source: script) {
            let result = appleScript.executeAndReturnError(&error)
            if let err = error {
                let code = err["NSAppleScriptErrorNumber"] as? Int
                let msg = err["NSAppleScriptErrorMessage"] as? String
                
                var details = ""
                if let msg = msg { details += msg }
                if let code = code { details += " (Code \(code))" }
                
                if code == -1743 {
                    details = loc("「システム設定」>「プライバシーとセキュリティ」>「オートメーション」でMusicの操作を許可してください",
                                  "Please allow Music control in System Settings > Privacy & Security > Automation") + " (-1743)"
                } else if code == -1728 {
                    details = loc("曲が見つかりませんでした", "Track not found") + " (-1728)"
                } else if code == -600 {
                    details = loc("Musicアプリが起動していません。Musicアプリを起動してから再度お試しください。", "Music app is not running. Please launch it and try again.") + " (-600)"
                }
                
                statusMessage = "AppleScript \(loc("エラー","error")): \(details.isEmpty ? "Unknown" : details)"
                return
            }
            statusMessage = result.stringValue ?? loc("完了", "Done")
        }
    }

    func createPlaylist() {
        let songs = songList
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        if playlistName.isEmpty || songs.isEmpty {
            statusMessage = loc("プレイリスト名と曲名が必要です", "Playlist name and songs are required")
            return
        }
        let script = buildAppleScript(playlistName: playlistName, songs: songs, libraryArtistName: libraryArtistName)
        
        let workspace = NSWorkspace.shared
        if let url = workspace.urlForApplication(withBundleIdentifier: "com.apple.Music") {
            let isRunning = workspace.runningApplications.contains { $0.bundleIdentifier == "com.apple.Music" }
            if !isRunning {
                statusMessage = loc("Musicアプリを起動中...", "Launching Music app...")
                let conf = NSWorkspace.OpenConfiguration()
                conf.activates = true
                workspace.openApplication(at: url, configuration: conf) { (app, err) in
                    DispatchQueue.main.async {
                        if err != nil {
                            self.statusMessage = self.loc("Music起動失敗", "Failed to launch Music")
                            return
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            self.executeAppleScript(script)
                        }
                    }
                }
                return
            }
        }
        executeAppleScript(script)
    }

    private func escapeAppleScript(_ string: String) -> String {
        return string.replacingOccurrences(of: "\\", with: "\\\\")
                     .replacingOccurrences(of: "\"", with: "\\\"")
    }

    private func sanitizeForSearch(_ string: String) -> String {
        let pattern = "[^a-zA-Z0-9ぁ-んァ-ン一-龥]"
        if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) {
            let range = NSRange(location: 0, length: string.utf16.count)
            return regex.stringByReplacingMatches(in: string, options: [], range: range, withTemplate: " ")
                .components(separatedBy: .whitespacesAndNewlines)
                .filter { !$0.isEmpty }
                .joined(separator: " ")
        }
        return string
    }

    func buildAppleScript(playlistName: String, songs: [String], libraryArtistName: String) -> String {
        let safePlaylistName = escapeAppleScript(playlistName)
        let safeArtistName = escapeAppleScript(libraryArtistName)
        
        // Use AppleScript to do a broader search by iterating and comparing
        // Since 'whose name contains' is strict about special characters,
        // we will construct a script that searches using the sanitized keywords.
        
        let adds = songs.map { title in
            let keywords = sanitizeForSearch(title).components(separatedBy: " ")
            let artistKeywords = sanitizeForSearch(libraryArtistName).components(separatedBy: " ")
            
            // Build the condition carefully. We search through library playlist 1.
            // If the user provided an artist, we also check that.
            var trackConditions: [String] = []
            for keyword in keywords {
                if !keyword.isEmpty {
                    trackConditions.append("name contains \"\(escapeAppleScript(keyword))\"")
                }
            }
            if !safeArtistName.isEmpty {
                for artistKeyword in artistKeywords {
                    if !artistKeyword.isEmpty {
                        trackConditions.append("artist contains \"\(escapeAppleScript(artistKeyword))\"")
                    }
                }
            }
            
            let conditionString = trackConditions.isEmpty ? "name contains \"\"" : trackConditions.joined(separator: " and ")
            
            return """
            try
                set foundTracks to (every track of library playlist 1 whose \(conditionString))
                if length of foundTracks > 0 then
                    duplicate (item 1 of foundTracks) to newPlaylist
                end if
            end try
            """
        }.joined(separator: "\n")

        return """
        tell application "Music"
            activate
            set newPlaylist to make new user playlist with properties {name:"\(safePlaylistName)"}
            \(adds)
        end tell
        return "OK"
        """
    }

} // ContentView

// MARK: - 画像クロップ選択ビュー
struct ImageCropView: View {

    let image: NSImage
    let onCrop: (CGImage) -> Void

    @State private var startPoint: CGPoint = .zero
    @State private var currentPoint: CGPoint = .zero
    @State private var isDragging: Bool = false

    private var selectionRect: CGRect {
        CGRect(
            x: min(startPoint.x, currentPoint.x),
            y: min(startPoint.y, currentPoint.y),
            width: abs(currentPoint.x - startPoint.x),
            height: abs(currentPoint.y - startPoint.y)
        )
    }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                Image(nsImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: geo.size.width, height: geo.size.height)

                if isDragging && selectionRect.width > 2 && selectionRect.height > 2 {
                    Rectangle()
                        .stroke(Color.red, lineWidth: 2)
                        .background(Color.red.opacity(0.1))
                        .frame(width: selectionRect.width, height: selectionRect.height)
                        .offset(x: selectionRect.minX, y: selectionRect.minY)
                }
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 4, coordinateSpace: .local)
                    .onChanged { value in
                        if !isDragging {
                            startPoint = value.startLocation
                            isDragging = true
                        }
                        currentPoint = value.location
                    }
                    .onEnded { _ in
                        isDragging = false
                        guard selectionRect.width > 10, selectionRect.height > 10 else { return }
                        cropAndReturn(viewSize: geo.size)
                    }
            )
            .cursor(.crosshair)
        }
        .background(Color.black.opacity(0.05))
        .cornerRadius(8)
    }

    private func cropAndReturn(viewSize: CGSize) {
        guard let cgImage = image.cgImage(forProposedRect: nil, context: nil, hints: nil) else { return }
        let imgW = CGFloat(cgImage.width)
        let imgH = CGFloat(cgImage.height)
        let scale = min(viewSize.width / imgW, viewSize.height / imgH)
        let displayW = imgW * scale
        let displayH = imgH * scale
        let offsetX = (viewSize.width - displayW) / 2
        let offsetY = (viewSize.height - displayH) / 2
        let cropX = max(0, (selectionRect.minX - offsetX) / scale)
        let cropY = max(0, (selectionRect.minY - offsetY) / scale)
        let cropW = min(imgW - cropX, selectionRect.width / scale)
        let cropH = min(imgH - cropY, selectionRect.height / scale)
        guard cropW > 0, cropH > 0 else { return }
        if let cropped = cgImage.cropping(to: CGRect(x: cropX, y: cropY, width: cropW, height: cropH)) {
            onCrop(cropped)
        }
    }
}

// MARK: - カーソル拡張
extension View {
    func cursor(_ cursor: NSCursor) -> some View {
        self.onHover { inside in
            if inside { cursor.push() } else { NSCursor.pop() }
        }
    }
}

// MARK: - 行選択ビュー
struct LineSelectorView: View {

    @Binding var lines: [SongLine]
    let language: String
    let onConfirm: () -> Void

    private func loc(_ ja: String, _ en: String) -> String {
        language == "ja" ? ja : en
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(loc("行を選択・編集", "Select & Edit Lines"))
                    .font(.headline)
                Spacer()
                Button(loc("🧹 説明を除去", "🧹 Strip suffix")) {
                    for i in lines.indices { lines[i].text = stripSuffix(lines[i].text) }
                }
                Button(loc("全選択", "All")) { for i in lines.indices { lines[i].isSelected = true } }
                Button(loc("全解除", "None")) { for i in lines.indices { lines[i].isSelected = false } }
            }
            Divider()
            ScrollView {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach($lines) { $line in
                        HStack {
                            Toggle("", isOn: $line.isSelected)
                                .toggleStyle(.checkbox)
                                .labelsHidden()
                            TextField("", text: $line.text)
                                .textFieldStyle(.plain)
                                .foregroundColor(line.isSelected ? .primary : .secondary)
                                .opacity(line.isSelected ? 1.0 : 0.4)
                        }
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                    }
                }
            }
            Divider()
            HStack {
                Spacer()
                Text(loc("\(lines.filter { $0.isSelected }.count) 曲選択中",
                         "\(lines.filter { $0.isSelected }.count) selected"))
                    .foregroundColor(.secondary)
                    .font(.caption)
                Button(loc("✅ 曲リストに反映", "✅ Apply to Song List")) { onConfirm() }
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(10)
        .background(Color.gray.opacity(0.05))
        .cornerRadius(8)
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.2)))
    }

    private func stripSuffix(_ text: String) -> String {
        let pattern = #"[\s\-/~～（\(【\[].+"#
        if let range = text.range(of: pattern, options: .regularExpression) {
            return String(text[..<range.lowerBound]).trimmingCharacters(in: .whitespaces)
        }
        return text
    }
}

import SwiftUI

struct HelpView: View {

    let language: String
    @Environment(\.dismiss) private var dismiss

    private func loc(_ ja: String, _ en: String) -> String {
        language == "ja" ? ja : en
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // ヘッダー
            HStack {
                Text(loc("使い方ガイド", "How to Use"))
                    .font(.title2)
                    .bold()
                Spacer()
                Button(loc("閉じる", "Close")) { dismiss() }
            }
            .padding()

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 基本的な使い方
                    helpSection(
                        title: loc("📁 ファイルからセットリストを読み取る", "📁 Read Setlist from File"),
                        steps: language == "ja" ? [
                            "セットリストのPDF・JPG・PNGをドラッグ&ドロップ",
                            "赤枠で曲名が書かれた部分をドラッグして囲む",
                            "チェックリストで必要な曲だけ選択",
                            "「✅ 曲リストに反映」をクリック"
                        ] : [
                            "Drag & Drop a PDF, JPG, or PNG setlist",
                            "Draw a red box around the song title area",
                            "Select only the songs you need from the checklist",
                            "Click '✅ Apply to Song List'"
                        ]
                    )

                    helpSection(
                        title: loc("🌐 Setlist.fmから検索する", "🌐 Search from Setlist.fm"),
                        steps: language == "ja" ? [
                            "「Setlist.fmで検索」ボタンをクリック",
                            "アーティスト名を入力して検索",
                            "一覧からライブを選択すると曲リストに反映"
                        ] : [
                            "Click the 'Search Setlist.fm' button",
                            "Enter an artist name and search",
                            "Select a concert from the list to populate the song list"
                        ]
                    )

                    helpSection(
                        title: loc("🎵 プレイリストを作成する", "🎵 Create a Playlist"),
                        steps: language == "ja" ? [
                            "曲リストに1行1曲で曲名を入力（または自動入力）",
                            "プレイリスト名を入力",
                            "アーティスト名を入力すると絞り込み検索（任意）",
                            "「🎵 プレイリスト作成」をクリック"
                        ] : [
                            "Enter one song per line in the song list (or auto-populate)",
                            "Enter a playlist name",
                            "Optionally enter an artist name to filter search",
                            "Click '🎵 Create Playlist'"
                        ]
                    )

                    // FAQ
                    VStack(alignment: .leading, spacing: 10) {
                        Text("FAQ")
                            .font(.headline)

                        faqItem(
                            q: loc("PDFが読み取れない", "PDF is not recognized"),
                            a: loc("スキャンされた画像PDFの場合、OCRで読み取ります。赤枠で曲名部分を囲んでください。",
                                   "Scanned image PDFs are read via OCR. Draw a red box around the song title area.")
                        )
                        faqItem(
                            q: loc("曲がプレイリストに追加されない", "Songs are not added to the playlist"),
                            a: loc("Musicライブラリに同名の曲があるか確認してください。アーティスト名を入力すると絞り込めます。",
                                   "Check if the song exists in your Music library. Entering an artist name can help narrow the search.")
                        )
                        faqItem(
                            q: loc("対応ファイル形式は？", "What file formats are supported?"),
                            a: loc("PDF・JPG・PNG に対応しています。",
                                   "PDF, JPG, and PNG are supported.")
                        )
                    }
                    .padding()
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(8)
                }
                .padding()
            }
        }
        .frame(width: 480, height: 500)
    }

    private func helpSection(title: String, steps: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            ForEach(Array(steps.enumerated()), id: \.offset) { i, step in
                HStack(alignment: .top, spacing: 8) {
                    Text("\(i + 1).")
                        .foregroundColor(.secondary)
                        .frame(width: 20, alignment: .trailing)
                    Text(step)
                }
                .font(.body)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(8)
    }

    private func faqItem(q: String, a: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Q: \(q)").bold().font(.subheadline)
            Text("A: \(a)").font(.subheadline).foregroundColor(.secondary)
        }
    }
}

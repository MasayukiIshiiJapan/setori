import SwiftUI

struct SetlistSearchView: View {

    @StateObject private var service = SetlistFMService()
    @State private var artistName: String = ""
    let language: String
    let onSelect: ([String]) -> Void
    @Environment(\.dismiss) private var dismiss

    private func loc(_ ja: String, _ en: String) -> String {
        language == "ja" ? ja : en
    }

    var body: some View {
        VStack(spacing: 0) {

            // ヘッダー
            HStack {
                Text(loc("Setlist.fmで検索", "Search Setlist.fm"))
                    .font(.title2).bold()
                Spacer()
                Button(loc("閉じる", "Close")) { dismiss() }
            }
            .padding()

            Divider()

            // 検索バー
            HStack {
                TextField(loc("アーティスト名", "Artist name"), text: $artistName)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit { Task { await service.searchSetlists(artistName: artistName) } }

                Button(loc("検索", "Search")) {
                    Task { await service.searchSetlists(artistName: artistName) }
                }
                .buttonStyle(.borderedProminent)
                .disabled(artistName.isEmpty)
            }
            .padding()

            Divider()

            // 結果
            if service.isLoading {
                Spacer()
                ProgressView(loc("検索中...", "Searching..."))
                Spacer()

            } else if !service.errorMessage.isEmpty {
                Spacer()
                Text(service.errorMessage)
                    .foregroundColor(.secondary)
                Spacer()

            } else if service.setlists.isEmpty {
                Spacer()
                Text(loc("アーティスト名を入力して検索してください", "Enter an artist name to search"))
                    .foregroundColor(.secondary)
                Spacer()

            } else {
                List(service.setlists) { setlist in
                    Button {
                        onSelect(setlist.songNames)
                        dismiss()
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(setlist.displayName)
                                .font(.subheadline).bold()
                            Text(loc("\(setlist.songNames.count)曲",
                                     "\(setlist.songNames.count) songs"))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(width: 460, height: 480)
    }
}

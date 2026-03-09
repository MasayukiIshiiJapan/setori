import Foundation
import Combine

// MARK: - Setlist.fm API モデル

struct SetlistFMResponse: Codable {
    let setlist: [Setlist]?
    let total: Int?
}

struct Setlist: Codable, Identifiable {
    var id: String { eventDate + (venue?.name ?? "") }
    let eventDate: String
    let venue: Venue?
    let sets: Sets?

    var songNames: [String] {
        sets?.set?.flatMap { $0.song ?? [] }.compactMap { $0.name } ?? []
    }

    var displayName: String {
        "\(eventDate) - \(venue?.name ?? "Unknown") (\(venue?.city?.name ?? ""))"
    }
}

struct Sets: Codable {
    let set: [SetSection]?
}

struct SetSection: Codable {
    let song: [Song]?
}

struct Song: Codable {
    let name: String?
}

struct Venue: Codable {
    let name: String?
    let city: City?
}

struct City: Codable {
    let name: String?
    let country: Country?
}

struct Country: Codable {
    let name: String?
}

// MARK: - Setlist.fm サービス

class SetlistFMService: ObservableObject {

    private let apiKey = "" // Set your Setlist.fm API key here
    private let baseURL = "https://api.setlist.fm/rest/1.0"

    @Published var setlists: [Setlist] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    func searchSetlists(artistName: String) async {
        guard !apiKey.isEmpty else {
            await MainActor.run {
                errorMessage = "APIキーが設定されていません。SetlistFMService.swift を確認してください。"
                isLoading = false
            }
            return
        }
        guard !artistName.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        await MainActor.run {
            isLoading = true
            errorMessage = ""
            setlists = []
        }

        guard let encoded = artistName.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(baseURL)/search/setlists?artistName=\(encoded)&p=1") else {
            await MainActor.run {
                errorMessage = "URLエラー"
                isLoading = false
            }
            return
        }

        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let response = try JSONDecoder().decode(SetlistFMResponse.self, from: data)
            let results = (response.setlist ?? []).filter { !$0.songNames.isEmpty }

            await MainActor.run {
                setlists = results
                isLoading = false
                if results.isEmpty {
                    errorMessage = "セットリストが見つかりませんでした"
                }
            }
        } catch {
            await MainActor.run {
                errorMessage = "通信エラー: \(error.localizedDescription)"
                isLoading = false
            }
        }
    }
}

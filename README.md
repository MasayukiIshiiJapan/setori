# SETORI

SETORIは、画像・PDFやSetlist.fmから曲名リストを抽出し、Apple Musicのプレイリストを自動作成するmacOSアプリケーションです。

## 主な機能

- **OCRによる曲抽出**: ライブのセットリスト画像やPDFをドラッグ＆ドロップし、範囲を指定するだけで曲名をテキストとして抽出します。
- **Setlist.fm 連携**: アーティスト名で検索し、公開されているセットリストを直接取り込めます。
- ** Apple Music プレイリスト作成**: 抽出した曲リストから、Apple Music（Musicアプリ）に新しいプレイリストを一括作成します。
- **多言語対応**: OCRは日本語、英語を始め、多数の言語に対応しています。UIは日本語と英語に対応しています。

## セットアップ

### 1. APIキーの設定

Setlist.fmからのデータ取得機能を利用するには、個人のAPIキーが必要です。

1. [Setlist.fm API](https://api.setlist.fm/docs/rest/1.0/index.html) でアカウントを作成し、APIキーを取得します。
2. `SETORI/SETORI/SetlistFMService.swift` を開き、以下の行を編集して取得したキーを入力してください。
   ```swift
   private let apiKey = "YOUR_API_KEY_HERE"
   ```

### 2. ビルド

- Xcode 15.0以上が必要です。
- `SETORI.xcodeproj` を開き、ビルドターゲットを Mac に設定して実行します。

### 3. プライバシー設定

プレイリスト作成時に Apple Music を操作するため、初回実行時にオートメーションの許可が求められます。
もしエラー（-1743）が出る場合は、「システム設定」>「プライバシーとセキュリティ」>「オートメーション」でSETORIによるMusicの操作を許可してください。

## ライセンス

このプロジェクトは MIT License の下で公開されています。詳細は [LICENSE](LICENSE) ファイル（もしあれば）を参照してください。

---

Developed by [ishii-masayuki.com](https://ishii-masayuki.com)
Support: [Buy Me a Coffee](https://buymeacoffee.com/masayukiishii)

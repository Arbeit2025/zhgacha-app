# 中国語単語ガチャ（iOSアプリ版）

SwiftUI で作ったネイティブiOSアプリの Xcode プロジェクト一式です。
ガチャで単語を引いて集める形式で、単語データは全600語（HSK1〜3級相当）です。コレクションは端末に保存されます。

## 構成

| ファイル | 役割 |
|---|---|
| `ZhgachaApp.xcodeproj` | Xcodeプロジェクト（iOS 17以上、Bundle ID: com.arbeit.zhgacha） |
| `ZhgachaApp/ZhgachaApp.swift` | アプリの入り口 |
| `ZhgachaApp/ContentView.swift` | メイン画面（ガチャ・カード表示・コレクション） |
| `ZhgachaApp/GameStore.swift` | 状態管理・UserDefaultsへの保存・中国語の発音再生（AVSpeechSynthesizer） |
| `ZhgachaApp/Word.swift` | 単語データの型 |
| `ZhgachaApp/Words.swift` | 単語データ600語（HSK1〜3級相当・各語に級レベルつき） |
| `ZhgachaApp/Assets.xcassets` | アイコン（icon-1024.png）・アクセントカラー |
| `ZhgachaApp/Localizable.xcstrings` | 言語カタログ（開発言語は日本語） |

## Macで開いて実機で動かすまで

1. このフォルダを Mac に持っていく（GitHubから clone する。ただし icon-1024.png は容量の都合で別途コピーが必要な場合がある）
2. Xcode で `ZhgachaApp.xcodeproj` を開く
3. ターゲット ZhgachaApp の「Signing & Capabilities」で自分の Apple ID のチームを選ぶ（無料の Personal Team でも実機インストールは可能。その場合は7日で期限切れになる）
4. iPhone を接続して実行（▶）

## App Storeの状況

- App Store Connect に登録済みで、審査提出まで完了しています（現在の状態は App Store Connect で確認してください）
- 署名ビルドとアップロードは GitHub Actions の iOS Release ワークフローで行います。手順はそちらのワークフロー定義が正本です
- このアプリはデータ収集なし・通信なしで、プライバシー申告は「データ収集なし」です

## 注意

- 署名なしビルドと署名ビルドの両方で、ビルドが通ることを確認済みです

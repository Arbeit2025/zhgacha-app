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

## App Storeに出すまでの残り

1. Apple Developer Program への登録（年額 $99、本人の Apple ID・支払い・本人確認が必要）
2. 上記の署名を有料チームに切り替え
3. App Store Connect でアプリ情報を登録（説明文・キーワード・スクリーンショット・プライバシー申告。このアプリはデータ収集なし・通信なしなので申告は「データ収集なし」）
4. Xcode から Archive → App Store Connect へアップロード
5. 審査提出（通常1〜3日程度）

## 注意

- このプロジェクトは Linux 環境で作成したため、Xcodeでのコンパイル確認は未実施です。最初のビルドで軽微な修正が要る可能性があります。
- 無料の Personal Team 署名だと、自分のiPhoneに入れて試すことはできますが、App Storeへの提出はできません。

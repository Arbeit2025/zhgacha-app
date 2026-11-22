// ContentView.swift
// 中国語単語ガチャ（iOSアプリ版）メイン画面
// 遊び方はミニゲーム集 zhgacha と同じ：ガチャで全110語のコレクション完成を目指す。

import SwiftUI

struct ContentView: View {
    @StateObject private var store = GameStore()
    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Text("「ガチャを引く」を押すと、中国語の単語（HSK初級〜中級程度）が1つランダムで出ます。簡体字・ピンイン・日本語訳・例文つき。全\(zhWords.count)語のコレクション完成を目指そう。集めた単語はこの端末に保存されます。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    drawCard
                    collectionCard
                }
                .padding()
            }
            .navigationTitle("🇨🇳 中国語単語ガチャ")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - ガチャ部分

    private var drawCard: some View {
        VStack(spacing: 14) {
            Button {
                store.draw()
            } label: {
                Text("🎰 ガチャを引く")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .controlSize(.large)

            if let word = store.lastWord {
                VStack(spacing: 6) {
                    Text(word.hanzi)
                        .font(.system(size: 52, weight: .bold))
                    Text(word.pinyin)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.red)
                    Text(word.meaning)
                        .font(.title3)

                    if store.lastIsNew {
                        Text("🆕 新しい単語をゲット！")
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 3)
                            .background(Color.orange, in: Capsule())
                            .foregroundStyle(.white)
                    } else {
                        Text("すでに持っている単語です")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    VStack(spacing: 2) {
                        Text(word.exampleCN)
                        Text(word.exampleJP)
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    }
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.top, 6)

                    Button {
                        store.speak(word)
                    } label: {
                        Label("発音を聞く", systemImage: "speaker.wave.2.fill")
                            .font(.subheadline)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                }
                .frame(maxWidth: .infinity)
                .transition(.scale.combined(with: .opacity))
            } else {
                Text("まだ引いていません。ガチャを引いてみよう。")
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 24)
            }

            HStack(spacing: 10) {
                statBox(value: "\(store.collected.count)", label: "集めた種類 / \(zhWords.count)")
                statBox(value: "\(store.draws)", label: "引いた回数")
                statBox(value: store.best > 0 ? "\(store.best)" : "—", label: "ベスト（種類数）")
            }

            ProgressView(value: Double(store.collected.count), total: Double(zhWords.count))
                .tint(.orange)

            if store.isComplete {
                Text("🎉 コンプリート！ 全\(zhWords.count)語を集めました！")
                    .font(.headline)
                    .foregroundStyle(.orange)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
        .animation(.easeOut(duration: 0.25), value: store.lastIndex)
    }

    private func statBox(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.title2.weight(.bold))
            Text(label).font(.caption2).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
    }

    // MARK: - コレクション部分

    private var collectionCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("📖 コレクション（\(store.collected.count) / \(zhWords.count) 種）")
                .font(.headline)

            if store.collected.isEmpty {
                Text("まだ単語を集めていません。")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(store.collected, id: \.self) { i in
                    let w = zhWords[i]
                    HStack(alignment: .firstTextBaseline, spacing: 10) {
                        Text(w.hanzi).font(.body.weight(.bold))
                        Text(w.pinyin).foregroundStyle(.red)
                        Text(w.meaning).foregroundStyle(.secondary)
                        Spacer()
                    }
                    .font(.subheadline)
                    Divider()
                }
            }

            Button("コレクションをリセット", role: .destructive) {
                showResetAlert = true
            }
            .font(.subheadline)
            .alert("リセットしますか？", isPresented: $showResetAlert) {
                Button("リセット", role: .destructive) { store.reset() }
                Button("キャンセル", role: .cancel) {}
            } message: {
                Text("コレクションと記録が消えます。")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ContentView()
}

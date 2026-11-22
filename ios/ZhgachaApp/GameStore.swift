// GameStore.swift
// 中国語単語ガチャ：状態管理と端末への保存（UserDefaults）
// Web版（セッションのみ保持）と違い、アプリ版はコレクションを端末に保存する。

import Foundation
import AVFoundation

@MainActor
final class GameStore: ObservableObject {
    @Published private(set) var collected: [Int] = []
    @Published private(set) var draws: Int = 0
    @Published private(set) var lastIndex: Int? = nil
    @Published private(set) var lastIsNew: Bool = false
    @Published private(set) var best: Int = 0

    private let key = "zhgacha-app-ios-v1"
    private let synthesizer = AVSpeechSynthesizer()

    var lastWord: Word? {
        guard let i = lastIndex, zhWords.indices.contains(i) else { return nil }
        return zhWords[i]
    }

    var isComplete: Bool { collected.count >= zhWords.count }

    init() {
        load()
    }

    func draw() {
        let idx = Int.random(in: 0..<zhWords.count)
        let isNew = !collected.contains(idx)
        if isNew { collected.append(idx) }
        draws += 1
        lastIndex = idx
        lastIsNew = isNew
        best = max(best, collected.count)
        save()
    }

    func reset() {
        collected = []
        draws = 0
        lastIndex = nil
        lastIsNew = false
        best = 0
        save()
    }

    func speak(_ word: Word) {
        let utterance = AVSpeechUtterance(string: word.hanzi)
        utterance.voice = AVSpeechSynthesisVoice(language: "zh-CN")
        utterance.rate = 0.42
        synthesizer.stopSpeaking(at: .immediate)
        synthesizer.speak(utterance)
    }

    // MARK: - 保存

    private struct Saved: Codable {
        var collected: [Int]
        var draws: Int
        var lastIndex: Int?
        var lastIsNew: Bool
        var best: Int
    }

    private func save() {
        let saved = Saved(collected: collected, draws: draws, lastIndex: lastIndex, lastIsNew: lastIsNew, best: best)
        if let data = try? JSONEncoder().encode(saved) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let saved = try? JSONDecoder().decode(Saved.self, from: data) else { return }
        collected = saved.collected.filter { zhWords.indices.contains($0) }
        draws = saved.draws
        lastIndex = saved.lastIndex
        lastIsNew = saved.lastIsNew
        best = max(saved.best, collected.count)
    }
}

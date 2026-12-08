// Word.swift
// 中国語単語ガチャ：単語1件分のデータ構造

import Foundation

struct Word: Identifiable, Equatable {
    var id: String { hanzi }
    let hanzi: String
    let pinyin: String
    let meaning: String
    let exampleCN: String
    let exampleJP: String
    let level: Int
}

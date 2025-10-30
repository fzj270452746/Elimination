//
//  VerdantiaRecords.swift
//

import Foundation

struct VerdantiaRecord: Codable {
    let score: Int
    let hard: Bool
    let date: Date
}

final class VerdantiaRecordsStore {
    static let shared = VerdantiaRecordsStore()
    let key = "verdantia.records"
    var records: [VerdantiaRecord] = []

    init() {
        load()
    }

    func append(score: Int, isHard: Bool, date: Date) {
        var list = records
        list.append(VerdantiaRecord(score: score, hard: isHard, date: date))
        records = list.sorted { $0.score > $1.score }
        save()
    }

    func save() {
        let enc = JSONEncoder()
        enc.dateEncodingStrategy = .iso8601
        if let data = try? enc.encode(records) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func load() {
        guard let data = UserDefaults.standard.data(forKey: key) else { records = []; return }
        let dec = JSONDecoder()
        dec.dateDecodingStrategy = .iso8601
        if let arr = try? dec.decode([VerdantiaRecord].self, from: data) {
            records = arr
        } else {
            records = []
        }
    }

    func clear() {
        records = []
        save()
    }
}



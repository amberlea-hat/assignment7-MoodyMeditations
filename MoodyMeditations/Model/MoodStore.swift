//
//  JournalStore.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 9/29/25.
//

import Foundation
import SwiftUI

struct MoodEntry: Identifiable, Codable {
    let id: UUID
    let mood: Mood
    let date: Date
    let description: String
    
    init(mood: Mood, date: Date, description: String) {
        self.id = UUID()
        self.mood = mood
        self.date = date
        self.description = description
    }
}

class MoodStore: ObservableObject {
    @Published var entries: [MoodEntry] = []
    
    init(loadData: Bool = true) {
        if loadData {
            entries = load()
        }
    }
    
    func addMood(mood: Mood, date: Date, description: String) {
        let entry = MoodEntry(mood: mood, date: date, description: description)
        entries.append(entry)
        save(entry)
    }
    
    private func save(_ entry: MoodEntry) {
        let path = URL.documentsDirectory
            .appendingPathComponent("\(entry.id.uuidString).mood")
        do {
            let data = try JSONEncoder().encode(entry)
            try data.write(to: path)
        } catch {
            print("Error saving mood:", error)
        }
    }
    
    private func load() -> [MoodEntry] {
        var loaded: [MoodEntry] = []
        let path = URL.documentsDirectory.path
        
        guard
            let enumerator = FileManager.default.enumerator(atPath: path),
            let files = enumerator.allObjects as? [String]
        else { return loaded }
        
        let moodFiles = files.filter { $0.contains(".mood") }
        for file in moodFiles {
            do {
                let filePath = path + "/" + file
                let data = try Data(contentsOf: URL(fileURLWithPath: filePath))
                let entry = try JSONDecoder().decode(MoodEntry.self, from: data)
                loaded.append(entry)
            } catch {
                print("Error loading mood:", error)
            }
        }
        
        return loaded
    }
    
    func remove(_ entry: MoodEntry) {
        entries.removeAll { $0.id == entry.id }
        
        let path = URL.documentsDirectory.appendingPathComponent("\(entry.id.uuidString).mood")
        try? FileManager.default.removeItem(at: path)
    }
}

//
//  AffirmationStore.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import Foundation
import SwiftUI

struct AffirmationEntry: Identifiable, Codable {
    let id: UUID
    let text: String
    let imageData: Data?
}

class AffirmationStore: ObservableObject {
    @Published var entries: [AffirmationEntry] = []
    
    init(loadData: Bool = true) {
        if loadData {
            entries = load()
        }
    }
    
    func addAffirmation(text: String, image: UIImage? = nil) {
        let data = image?.jpegData(compressionQuality: 0.8)
        let entry = AffirmationEntry(id: UUID(), text: text, imageData: data)
        entries.append(entry)
        save(entry)
    }
        
    private func save(_ entry: AffirmationEntry) {
        let path = URL.documentsDirectory
            .appendingPathComponent("\(entry.id.uuidString).affirmation")
        do {
            let data = try JSONEncoder().encode(entry)
            try data.write(to: path)
        } catch {
            print("Error saving affirmation:", error)
        }
    }
    
    func load() -> [AffirmationEntry] {
        var loaded: [AffirmationEntry] = []
        let path = URL.documentsDirectory.path
        
        guard
            let enumerator = FileManager.default.enumerator(atPath: path),
            let files = enumerator.allObjects as? [String]
        else { return loaded }
        
        let affirmationFiles = files.filter { $0.contains(".affirmation") }
        for file in affirmationFiles {
            do {
                let filePath = path + "/" + file
                let data = try Data(contentsOf: URL(fileURLWithPath: filePath))
                let entry = try JSONDecoder().decode(AffirmationEntry.self, from: data)
                loaded.append(entry)
            } catch {
                print("Error loading affirmation:", error)
            }
        }
        
        return loaded
    }
    
    func randomAffirmation() -> AffirmationEntry? {
        entries.randomElement()
    }
    
    func remove(_ entry: AffirmationEntry) {
        entries.removeAll { $0.id == entry.id }
        
        let path = URL.documentsDirectory
            .appendingPathComponent("\(entry.id.uuidString).affirmation")
        try? FileManager.default.removeItem(at: path)
    }
}

extension URL {
    static var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}

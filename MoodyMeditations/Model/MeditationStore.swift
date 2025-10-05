//
//  MeditationStore.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/5/25.
//

import SwiftUI

class MeditationStore: ObservableObject {
    @Published var sessions: [MeditationSession] = []

    @AppStorage("calmnessRatings") private var ratingsData: Data = Data()

    init() {
        loadSessions()
    }

    func loadSessions() {
        sessions = (try? JSONDecoder().decode([MeditationSession].self, from: ratingsData)) ?? []
    }

    func saveSession(_ session: MeditationSession) {
        sessions.append(session)
        ratingsData = (try? JSONEncoder().encode(sessions)) ?? Data()
    }

    func removeSession(_ session: MeditationSession) {
        sessions.removeAll { $0.id == session.id }
        ratingsData = (try? JSONEncoder().encode(sessions)) ?? Data()
    }
}

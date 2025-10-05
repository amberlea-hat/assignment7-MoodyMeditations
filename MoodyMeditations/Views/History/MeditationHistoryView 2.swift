//
//  MeditationHistoryView 2.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import SwiftUI

struct MeditationHistoryView: View {
    @EnvironmentObject var store: MeditationStore
    @Binding var showHistory: Bool
    
    private var groupedSessions: [(date: Date, sessions: [MeditationSession])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: store.sessions.sorted(by: { $0.date < $1.date })) { session in
            calendar.startOfDay(for: session.date)
        }
        return grouped.map { (date: $0.key, sessions: $0.value) }
                      .sorted(by: { $0.date < $1.date })
    }
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text("Meditation History")
                    .font(.title)
                Spacer()
                Button {
                    showHistory = false
                } label: {
                    Image(systemName: "xmark.circle")
                        .font(.title)
                }
            }
            .padding()
            
            List {
                ForEach(groupedSessions, id: \.date) { dayGroup in
                    Section(header: Text(dayGroup.date, style: .date)) {
                        ForEach(Array(dayGroup.sessions.enumerated()), id: \.element.id) { index, session in
                            HStack {
                                Text("Session \(index + 1)")
                                Spacer()
                                HStack(spacing: 4) {
                                    ForEach(1...5, id: \.self) { i in
                                        Image(systemName: "wind.circle.fill")
                                            .foregroundColor(i <= session.rating ? .blue : .gray)
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .onDelete { offsets in
                            offsets.forEach { offset in
                                let sessionToDelete = dayGroup.sessions[offset]
                                store.removeSession(sessionToDelete)
                            }
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .listStyle(.plain)
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}

struct MeditationSession: Identifiable, Codable {
    let id: UUID
    let date: Date
    let rating: Int
    
    init(rating: Int, date: Date = Date()) {
        self.id = UUID()
        self.rating = rating
        self.date = date
    }
}

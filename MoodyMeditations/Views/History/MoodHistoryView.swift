//
//  MoodHistoryView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import SwiftUI

struct MoodHistoryView: View {
    @ObservedObject var store: MoodStore
    @Binding var showMoodHistory: Bool
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text("Mood History")
                    .font(.title2)
                Spacer()
                Button {
                    showMoodHistory = false
                } label: {
                    Image(systemName: "xmark.circle")
                        .font(.title)
                }
            }
            .padding()
            
            if store.entries.isEmpty {
                Text("No moods recorded yet")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                List {
                    ForEach(store.entries) { entry in
                        HStack {
                            Image(systemName: entry.mood == .good ? "hand.thumbsup.fill" : "hand.thumbsdown.fill")
                                .foregroundColor(entry.mood == .good ? Color.green : Color.red)
                            
                            VStack(alignment: .leading) {
                                Text(entry.description.isEmpty ? "No description" : entry.description)
                                    .font(.subheadline)
                                
                                Text(entry.date, style: .date)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                    .onDelete { indexSet in
                        for index in indexSet {
                            let entry = store.entries[index]
                            store.remove(entry)
                        }
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}

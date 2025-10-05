//
//  AffirmationHistoryView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import SwiftUI

struct AffirmationHistoryView: View {
    @ObservedObject var store: AffirmationStore

    var body: some View {
        NavigationView {
            ZStack {
                Color("background")
                    .ignoresSafeArea()

                if store.entries.isEmpty {
                    VStack {
                        Spacer()
                        Text("No affirmations found")
                            .foregroundColor(.gray)
                            .font(.headline)
                        Spacer()
                    }
                } else {
                    List {
                        ForEach(store.entries) { entry in
                            NavigationLink(destination: AffirmationDetailView(entry: entry)) {
                                AffirmationRowView(entry: entry)
                            }
                            .listRowBackground(Color("background"))
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                let entry = store.entries[index]
                                store.remove(entry)
                            }
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .listStyle(.plain)
                }
            }
        }
        .navigationTitle("Affirmation History")
    }
}

struct AffirmationRowView: View {
    let entry: AffirmationEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.text)
                .font(.headline)
                .foregroundColor(.primary)
                .multilineTextAlignment(.leading)
        }
        .padding(.vertical, 4)
    }
}

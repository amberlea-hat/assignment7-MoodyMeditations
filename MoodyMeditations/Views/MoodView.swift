//
//  MoodView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 9/29/25.
//

import SwiftUI

struct MoodView: View {
    @StateObject private var moodStore = MoodStore()
    @StateObject private var affirmationStore = AffirmationStore()
    
    @State private var isDetailedView: Bool = false
    @State private var selectedMood: MoodSelectorView.Mood? = nil
    @State private var navigateToMeditation = false
    @State private var navigateToAffirmation = false
    @State private var navigateToReAffirmation = false
    
    @State private var showNegativeAlert = false
    @State private var showHistory = false
    
    @State private var selectedDate = Date()
    @State private var descriptionText = ""
    
    func saveMood() {
        guard let selected = selectedMood else { return }

        let moodToSave: Mood
        switch selected {
        case .good:
            moodToSave = .good
        case .bad:
            moodToSave = .bad
        }
        
        moodStore.addMood(
            mood: moodToSave,
            date: selectedDate,
            description: descriptionText
        )
        
        selectedMood = nil
        descriptionText = ""
        selectedDate = Date()
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color("background")
                    .ignoresSafeArea()
                VStack(spacing: 20) {
                    HStack(spacing: 30) {
                        NavigationLink(destination: MeditationView()) {
                            Label("Meditation", systemImage: "wind")
                                .font(.subheadline)
                                .foregroundColor(Color.blue)
                        }
                        
                        NavigationLink(destination: AffirmationsView(store: affirmationStore)) {
                            Label("Affirmations", systemImage: "quote.bubble")
                                .font(.subheadline)
                                .foregroundColor(Color.purple)
                        }
                    }
                    .padding(.top)
                    
                    Text("How are you feeling today?")
                        .font(.title2)
                        .padding(.top)
                    
                    Picker("View Mode", selection: $isDetailedView) {
                        Text("Quick Add").tag(false)
                        Text("Detailed View").tag(true)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding()
                    
                    MoodSelectorView(selectedMood: $selectedMood)
                    
                    if isDetailedView {
                        VStack(alignment: .leading, spacing: 15) {
                            DatePicker("Select Date & Time",
                                       selection: $selectedDate,
                                       displayedComponents: [.date, .hourAndMinute])
                            .labelsHidden()
                            
                            Text("Description:")
                            TextEditor(text: $descriptionText)
                                .frame(height: 100)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                                )
                                .frame(maxWidth: .infinity)
                                .padding()
                                .cornerRadius(8)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                    
                    Button(action: submitMood) {
                        Text("Submit")
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .padding(.horizontal)
                    }
                    
                    Spacer()

                    Button("View Mood History") {
                        showHistory = true
                    }
                    .foregroundColor(Color.black)
                    .sheet(isPresented: $showHistory) {
                        MoodHistoryView(store: moodStore, showMoodHistory: $showHistory)
                    }
                }
                .navigationTitle("Add Mood")
                .navigationBarTitleDisplayMode(.inline)
                .padding(.bottom)
                
                .alert("Negative Mood Detected", isPresented: $showNegativeAlert) {
                    Button("Positive Message") {
                        navigateToReAffirmation = true
                    }
                    Button("Meditate") {
                        navigateToMeditation = true
                    }
                    
                } message: {
                    Text("Select an option")
                }
                .navigationDestination(isPresented: $navigateToMeditation) {
                    MeditationView()
                }
                
                .navigationDestination(isPresented: $navigateToReAffirmation) {
                    ReaffirmationView(store: affirmationStore)
                }
                
                .navigationDestination(isPresented: $navigateToAffirmation) {
                    AffirmationsView(store: affirmationStore)
                }
            }
        }
    }
    
    func submitMood() {
        guard let mood = selectedMood else { return }
        
        saveMood()
        
        switch mood {
        case .good:
            navigateToAffirmation = true

        case .bad:
            showNegativeAlert = true
        }
    }
}


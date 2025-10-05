//
//  MoodSelectorView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/2/25.
//

import SwiftUI

struct MoodSelectorView: View {
    @Binding var selectedMood: Mood?
    enum Mood: String, CaseIterable {
        case good = "hand.thumbsup.circle.fill"
        case bad = "hand.thumbsdown.circle.fill"
    }
    
    var body: some View {
        HStack(spacing: 50) {
            ForEach(Mood.allCases, id: \.self) { mood in
                Image(systemName: mood.rawValue)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(selectedMood == mood ? Color.blue : Color.gray)
                    .onTapGesture { selectedMood = mood }
                    .scaleEffect(selectedMood == mood ? 1.2 : 1.0)
                    .animation(.spring(response: 0.3), value: selectedMood)
            }
        }
    }
}

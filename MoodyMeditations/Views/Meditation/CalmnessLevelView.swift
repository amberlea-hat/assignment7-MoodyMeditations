//
//  CalmnessLevelView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/2/25.
//

import SwiftUI

struct CalmnessLevelView: View {
    @ObservedObject var store: MeditationStore
    @State private var rating: Int = 0
    
    private let maximumRating = 5
    private let onColor = Color.white
    private let offColor = Color.gray
    
    var body: some View {
        VStack {
            HStack {
                ForEach(1...maximumRating, id: \.self) { index in
                    Button(action: {
                        rating = index
                        saveRating(index)
                    }) {
                        Image(systemName: "wind.circle")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                            .foregroundColor(index <= rating ? onColor : offColor)
                    }
                }
            }
            .font(.largeTitle)
        }
    }
    
    private func saveRating(_ newRating: Int) {
        store.saveSession(MeditationSession(rating: newRating))
    }
}

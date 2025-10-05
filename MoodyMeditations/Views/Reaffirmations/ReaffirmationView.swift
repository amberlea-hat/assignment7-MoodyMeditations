//
//  ReaffirmationView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import SwiftUI

struct ReaffirmationView: View {
    @ObservedObject var store: AffirmationStore
    @State private var currentAffirmation: AffirmationEntry?

    var body: some View {
        ZStack {
            Color("background")
                .ignoresSafeArea()
            VStack(spacing: 20) {
                Text("Refocus & Reaffirm")
                    .font(.title2)
                if let affirmation = currentAffirmation {
                    
                    if let data = affirmation.imageData,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 200)
                            .cornerRadius(10)
                    }
                    
                    Text(affirmation.text)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .padding()
                } else {
                    Text("No affirmations available")
                        .font(.title2)
                        .foregroundColor(.gray)
                        .padding()
                }
                
                Button("Show Another") {
                    pickRandomAffirmation()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.purple)
                .foregroundColor(.white)
                .cornerRadius(8)
                .padding(.horizontal)
            }
            .onAppear {
                pickRandomAffirmation()
            }
            .padding()
        }
    }
    
    private func pickRandomAffirmation() {
        currentAffirmation = store.randomAffirmation()
    }
}

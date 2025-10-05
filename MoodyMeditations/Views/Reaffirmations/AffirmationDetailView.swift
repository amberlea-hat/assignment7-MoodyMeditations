//
//  AffirmationDetailView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/5/25.
//

import SwiftUI

struct AffirmationDetailView: View {
    let entry: AffirmationEntry
    
    var body: some View {
        ZStack {
            Color("background")
                .ignoresSafeArea()
            VStack(spacing: 16) {
                Text(entry.text)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                
                if let data = entry.imageData,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 400)
                        .cornerRadius(12)
                        .padding()
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Affirmation")
        }
    }
}


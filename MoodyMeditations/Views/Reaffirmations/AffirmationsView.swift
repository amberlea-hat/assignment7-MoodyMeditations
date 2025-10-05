//
//  AffirmationsView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/3/25.
//

import SwiftUI

struct AffirmationsView: View {
    @ObservedObject var store: AffirmationStore
    @State private var affirmationText = ""
    @State private var selectedImage: UIImage? = nil
    @State private var isListView: Bool = false
    
    var body: some View {
        ZStack {
            Color("background")
                .ignoresSafeArea()
                .allowsHitTesting(false)
            ScrollView {
                VStack(spacing: 20) {
                    Picker("View Mode", selection: $isListView) {
                        Text("Add").tag(false)
                        Text("View").tag(true)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding()
                    
                    if isListView {
                        AffirmationHistoryView(store: store)
                            .frame(maxHeight: .infinity)
                    } else {
                        VStack(spacing: 20) {
                            Text("Add a Positive Affirmation")
                                .font(.title)
                                .bold()
                                .multilineTextAlignment(.center)
                                .padding(.top)
                            
                            AffirmationImageView(selectedImage: $selectedImage)
                            
                            TextEditor(text: $affirmationText)
                                .frame(height: 200)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                                )
                                .padding(.horizontal)
                            
                            Button(action: submitAffirmation) {
                                Text("Submit")
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.purple)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                                    .padding(.horizontal)
                            }
                            
                        }
                        Spacer()
                    }
                }
                .padding()
            }
        }
    }


        func submitAffirmation() {
            guard
                !affirmationText.isEmpty || selectedImage != nil
            else {
                return
            }
            
            store.addAffirmation(
                text: affirmationText,
                image: selectedImage)
            
            affirmationText = ""
            selectedImage = nil
        }
    }

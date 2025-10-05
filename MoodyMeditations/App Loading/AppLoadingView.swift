//
//  AppLoadingView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/5/25.
//

import SwiftUI

struct AppLoadingView: View {
    @State private var showBlinking = true
    
    var body: some View {
        if showBlinking {
            BlinkingCloudView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
                .background(Color.background)
                .onAppear {
                    withAnimation(
                        .linear(duration: 1.0)
                        .delay(2)) {
                            showBlinking = false
                        }
                }
        } else {
            ZStack {
                Color("background")
                MoodView()
                    .transition(.scale(scale: 0, anchor: .top))
            }
        }
    }
}

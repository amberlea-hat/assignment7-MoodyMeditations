//
//  MeditationView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/2/25.
//

import SwiftUI
import AVKit

struct MeditationView: View {
    @StateObject private var store = MeditationStore()
    @State private var showMeditationHistory = false
    @State private var timerDone = false
    @State private var startTimer = false
    
    private var player: AVPlayer {
        guard
            let url = Bundle.main.url(
                forResource: "meditation",
                withExtension: "mp4")
        else {
            fatalError("Video not found")
        }
        
        let player = AVPlayer(url: url)
        player.isMuted = false
        return player
    }
    
    var body: some View {
        ZStack {
            Color("background")
                .ignoresSafeArea()
            VStack {
                Text("Your Calm Awaits")
                    .font(.title2)
                    .padding()
                VideoPlayer(player: player)
                    .frame(height: 200)
                    .onAppear {
                        player.play()
                    }
                CalmnessLevelView(store: store)
                    .padding()
                Spacer()

                if startTimer {
                    TimerView(timerDone: $timerDone, size: 80)
                }
                
                Button(action: {
                    startTimer = true
                    player.play()
                }) {
                    Text("Start Meditation")
                        .font(.title2)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(Color.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                Button("Meditation History") {
                    showMeditationHistory = true
                }
                .buttonStyle(.plain)
                .foregroundColor(.blue)
                .sheet(isPresented: $showMeditationHistory) {
                    MeditationHistoryView(showHistory: $showMeditationHistory)
                        .environmentObject(store)
                }
            }
        }
    }
}

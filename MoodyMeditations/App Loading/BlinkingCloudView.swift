//
//  BlinkingCloudView.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/5/25.
//

import SwiftUI

struct BlinkingCloudView: View {
    @State private var eyesOpen = true
    
    let timer = Timer.publish(every: 0.8, on: .main, in: .common).autoconnect()
    
    var body: some View {
        Image(eyesOpen ? "open_eyes" : "closed_eyes")
            .ignoresSafeArea()
            .onReceive(timer) { _ in
                eyesOpen.toggle()
            }
    }
}

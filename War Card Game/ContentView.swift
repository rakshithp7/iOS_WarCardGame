//
//  ContentView.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .cardWars
    
    var body: some View {
        GeometryReader { geo in
            VStack () {
                Group {
                    switch selectedTab {
                    case .cardWars:
                        HighCardView()
                    case .blackjack:
                        BlackjackView()
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height * 0.9)
                .padding(.bottom, 20)
                
                // Fixed bottom tab bar overlay
                CustomTabBar(selectedTab: $selectedTab)
            }
        }
    }
}

#Preview {
    ContentView()
}

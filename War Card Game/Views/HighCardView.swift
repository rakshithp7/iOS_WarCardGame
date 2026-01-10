//
//  HigherCard.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

struct HighCardView: View {
    @State var playerCard:String = "card2"
    @State var cpuCard:String = "card3"
    @State var playerScore:Int = 0
    @State var cpuScore:Int = 0
    
    func dealCards(firstRound initial: Bool = false) {
        // Randomize cards
        let playerValue = Int.random(in: 2...14)
        let cpuValue = Int.random(in: 2...14)
        
        // Update card images
        playerCard = "card" + String(playerValue)
        cpuCard = "card" + String(cpuValue)
        
        // Calculate scores
        if (initial) { return }
        
        if (playerValue > cpuValue) {
            playerScore += 1
        } else if (playerValue < cpuValue) {
            cpuScore += 1
        }
    }
    
    var body: some View {
        VStack(spacing: 50) {
            Image("cardwarslogo")
            
            HStack(spacing: 50) {
                VStack(spacing: 20) {
                    Image(playerCard)
                    Text("Player")
                        .font(.headline)
                        .padding(.bottom, 10)
                    Text(String(playerScore))
                        .font(.largeTitle)
                }
                
                VStack(spacing: 20) {
                    Image(cpuCard)
                    Text("CPU")
                        .font(.headline)
                        .padding(.bottom, 10)
                    Text(String(cpuScore))
                        .font(.largeTitle)
                }
            }

            Button {
                dealCards()
            } label: {
                Image("button")
            }
        }
        .background {
            Image("background-plain")
        }
        .padding()
        .onAppear() {
            dealCards(firstRound: true)
        }
    }
}

#Preview {
    HighCardView()
}

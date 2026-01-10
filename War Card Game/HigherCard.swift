//
//  HigherCard.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

struct HigherCard: View {
    @State var playerCard:String = "card2"
    @State var cpuCard:String = "card3"
    @State var playerScore:Int = 0
    @State var cpuScore:Int = 0
    
    func dealCards() {
        print("Deal pressed")
//        Randomize cards
        var playerValue = Int.random(in: 2...14)
        var cpuValue = Int.random(in: 2...14)
//        Update card images
        playerCard = "card" + String(playerValue)
        cpuCard = "card" + String(cpuValue)
//        Calculate scores
        if (playerValue > cpuValue) {
            playerScore += 1
        } else if (playerValue < cpuValue) {
            cpuScore += 1
        }
    }
    
    var body: some View {
        VStack(spacing: 60) {
            Image("logo")
            
            HStack(spacing: 50) {
                Image(playerCard)
                Image(cpuCard)
            }

            Button {
                dealCards()
            } label: {
                Image("button")
            }
            
            HStack {
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Player")
                        .font(.headline)
                        .padding(.bottom, 10)
                    Text(String(playerScore))
                        .font(.largeTitle)
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    Text("CPU")
                        .font(.headline)
                        .padding(.bottom, 10)
                    Text(String(cpuScore))
                        .font(.largeTitle)
                }
                
                Spacer()
            }
            .foregroundStyle(.white)
            
        }
        .background {
            Image("background-plain")
        }
        .padding()
    }
}

#Preview {
    HigherCard()
}

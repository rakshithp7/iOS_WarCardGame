//
//  Blackjack.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

enum RoundOutcome: Equatable {
    case playerBust
    case dealerBust
    case playerWins
    case dealerWins
    case push
    
    var message: String {
        switch self {
        case .playerBust:  return "Player busts. Dealer wins."
        case .dealerBust:  return "Dealer busts. Player wins!"
        case .playerWins:  return "Player wins!"
        case .dealerWins:  return "Dealer wins."
        case .push:        return "Push."
        }
    }
    
    var color: Color {
        switch self {
        case .playerWins, .dealerBust:
            return .green
        case .dealerWins, .playerBust:
            return .red
        case .push:
            return .yellow
        }
    }
}

struct BlackjackView: View {
    @State private var deck: [Card] = []
    @State private var isPlayerTurn = false
    @State private var outcome: RoundOutcome? = nil
    @State private var playerCards: [Card] = []
    @State private var cpuCards: [Card] = []
    @State private var playerScore:Int = 0
    @State private var cpuScore:Int = 0
    
    func startNewRound() {
        deck = smallDeck().shuffled()
        playerCards = [deck.removeFirst(), deck.removeFirst()]
        cpuCards = [deck.removeFirst(), deck.removeFirst()]
        playerScore = handTotal(playerCards)
        cpuScore = handTotal(cpuCards)
        outcome = nil
        isPlayerTurn = true
    }
    
    func handTotal(_ cards: [Card]) -> Int {
        var total = cards.reduce(0) { $0 + $1.value }
        var aces = cards.filter { $0.name == "A" }.count // adjust if you name Ace differently
        
        while total > 21 && aces > 0 {
            total -= 10 // convert one Ace from 11 to 1
            aces -= 1
        }
        return total
    }
    
    func hit() {
        guard isPlayerTurn, outcome == nil, !deck.isEmpty else { return }
        playerCards.append(deck.removeFirst())
        playerScore = handTotal(playerCards)
        if playerScore >= 21 {
            stand() // auto proceed if 21 or bust
        }
    }
    
    func stand() {
        guard isPlayerTurn else { return }
        isPlayerTurn = false
        dealerPlay()
        decideOutcome()
    }
    
    func dealerPlay() {
        while handTotal(cpuCards) < 17, !deck.isEmpty {
            cpuCards.append(deck.removeFirst())
        }
        cpuScore = handTotal(cpuCards)
    }
    
    func decideOutcome() {
        let player = handTotal(playerCards)
        let dealer = handTotal(cpuCards)
        
        if player > 21 {
            outcome = .playerBust
        } else if dealer > 21 {
            outcome = .dealerBust
        } else if player > dealer {
            outcome = .playerWins
        } else if dealer > player {
            outcome = .dealerWins
        } else {
            outcome = .push
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Image("blackjacklogo")
                .resizable()
                .scaledToFit()
                .frame(height: 120)
            
            if let outcome {
                Text(outcome.message)
                    .font(.title2)
                    .bold()
                    .foregroundStyle(outcome.color)
                    .padding(.top, 8)
            }
            
            VStack {
                // Dealer Cards
                HStack(spacing: 30) {
                    ForEach(cpuCards) {card in
                        Image(card.image)
                            .blackJackCardStyle()
                    }
                    VStack() {
                        Text("CPU")
                            .font(.headline)
                        Text(String(cpuScore))
                            .font(.largeTitle)
                    }
                }
                
                // Player Cards
                HStack(spacing: 30) {
                    ForEach(playerCards) {card in
                        Image(card.image)
                            .blackJackCardStyle()
                    }
                    VStack() {
                        Text("You")
                            .font(.headline)
                        Text(String(playerScore))
                            .font(.largeTitle)
                    }
                }
            }
            .padding(.top, 30)
            
            HStack(spacing: 20) {
                if outcome == nil && isPlayerTurn {
                    Button {
                        stand()
                    } label: {
                        Label("Stand", systemImage: "hand.raised.palm.facing.fill")
                            .blackJackBtnStyle()
                    }
                    Button {
                        hit()
                    } label: {
                        Label("Hit", systemImage: "hand.draw.fill")
                            .blackJackBtnStyle()
                    }
                } else {
                    Button {
                        startNewRound()
                    } label: {
                        Label("Start new round", systemImage: "arrow.counterclockwise.circle.fill")
                            .blackJackBtnStyle()
                    }
                }
            }
            .padding(.top, 30)
            
            Spacer()
        }
        .background {
            Image("background-plain")
        }
        .padding()
        .onAppear { startNewRound() }
    }
}

#Preview {
    BlackjackView()
}

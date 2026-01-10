//
//  Constants.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import Foundation
import SwiftUI

struct Constants {
//    TEXT STRINGS
    static let cardWarsString = "Card Wars"
    static let blackJackString = "Blackjack"
}

extension Label {
    func blackJackBtnStyle() -> some View {
        self.font(.system(size: 20, weight: .bold, design: .default))
            .foregroundColor(.white)
            .padding()
            .background(.black.opacity(0.8))
            .cornerRadius(10)
            .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
    }
}

extension Image {
    func blackJackCardStyle() -> some View {
        self
            .resizable()
            .scaledToFit()
            .frame(height: 120)
    }
}

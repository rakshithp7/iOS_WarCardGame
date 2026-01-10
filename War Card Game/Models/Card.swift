//
//  Card.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

struct Card: Identifiable {
    var id: Int
    var name: String
    var image: String
    var value: Int
}

func smallDeck() -> [Card] {
    return [
        Card(id: 1,  name: "2",  image: "card2",  value: 2),
        Card(id: 2,  name: "3",  image: "card3",  value: 3),
        Card(id: 3,  name: "4",  image: "card4",  value: 4),
        Card(id: 4,  name: "5",  image: "card5",  value: 5),
        Card(id: 5,  name: "6",  image: "card6",  value: 6),
        Card(id: 6,  name: "7",  image: "card7",  value: 7),
        Card(id: 7,  name: "8",  image: "card8",  value: 8),
        Card(id: 8,  name: "9",  image: "card9",  value: 9),
        Card(id: 9,  name: "10", image: "card10", value: 10),
        Card(id: 10, name: "J",  image: "card11",  value: 10),
        Card(id: 11, name: "Q",  image: "card12",  value: 10),
        Card(id: 12, name: "K",  image: "card13",  value: 10),
        Card(id: 13, name: "A",  image: "card14",  value: 11)
    ]
}

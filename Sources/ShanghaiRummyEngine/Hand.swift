//
//  Hand.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Foundation
import PlayingCards

public struct Hand: Codable, Equatable, Sendable {
    private(set) var cards = [Card]()
    public var score: Int {
        var sum = 0
        for card in cards {
            switch card {
                case .joker:
                    sum += 50
                case .standard:
                sum += getPoints(pip: card.pip!)
            }
        }
        return sum
    }
    
    public mutating func add(_ card: Card) {
        cards.append(card)
    }
    
    public mutating func add(_ cards: [Card]) {
        self.cards.append(contentsOf: cards)
    }
    
    public mutating func reset() {
        self.cards = []
    }
    
    private func getPoints(pip: Pip) -> Int {
        switch pip {
        case .ace:
            return 15
        case .two:
            return 2
        case .three:
            return 3
        case .four:
            return 4
        case .five:
            return 5
        case .six:
            return 6
        case .seven:
            return 7
        case .eight:
            return 8
        case .nine:
            return 9
        case .ten, .jack, .queen, .king:
            return 10
        }
    }
}

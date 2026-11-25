//
//  SRSet.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Foundation
import PlayingCards

public struct SRSet: Identifiable, Codable {
    public var cards: [Card]
    public let id: UUID
    
    init(cards: [Card]) {
        id = UUID()
        self.cards = cards
    }
    
    public var isValid: Bool {
        guard cards.count > 2 else {return false}
        
        guard let targetPip = cards.compactMap({ $0.pip }).first else {
                // If there are no pips at all (e.g., all Jokers), it's technically a valid set!
            return true
        }
        
            // Check that every card is either a Joker or matches the target pip
        return cards.allSatisfy { card in
            card.pip == nil || card.pip == targetPip
        }
    }
}

//
//  SRRun.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Foundation
import PlayingCards

public struct SRRun: Identifiable, Codable {
    public var cards: [Card]
    public let id: UUID
    
    init(cards: [Card]) {
        self.id = UUID()
        self.cards = cards
    }
    
    public var isValid: Bool {
        guard cards.count >= 4 else { return false }
        
            // 1. Check Suits
        let suits = cards.compactMap { $0.suit }
        guard let targetSuit = suits.first else { return true }
        guard suits.allSatisfy({ $0 == targetSuit }) else { return false }
        
            // 2. Separate Pips and Jokers
        let pips = cards.compactMap { $0.pip }
        let jokerCount = cards.count - pips.count
        
            // If we only have Jokers, it's valid
        guard !pips.isEmpty else { return true }
        
            // 3. Check Sequence (Ace Low vs Ace High)
        let aceLowValues = pips.map { $0.lowValue }.sorted()
        let aceHighValues = pips.map { $0.highValue }.sorted()
        
        return canFormRun(values: aceLowValues, jokerCount: jokerCount) ||
        canFormRun(values: aceHighValues, jokerCount: jokerCount)
    }
    
    private func canFormRun(values: [Int], jokerCount: Int) -> Bool {
            // Check for duplicates (a run cannot have two of the same non-Joker card)
        guard Set(values).count == values.count else { return false }
        
        let minVal = values.first!
        let maxVal = values.last!
        
        let totalSpan = maxVal - minVal + 1
        let missingCards = totalSpan - values.count
        
            // We can form a run if we have enough jokers to fill the missing gaps
        return missingCards <= jokerCount
    }
}

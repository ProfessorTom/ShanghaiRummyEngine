//
//  Dealer.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/15/26.
//

import Foundation
import PlayingCards


public struct Dealer: Codable {
    private var shoe: Shoe
    private var discardPile: DiscardPile
    public var topCardOfDiscardPile: Card? {
        return discardPile.peek()
    }
    public var numberOfCardsInDiscardPile: Int {
        return discardPile.count
    }
    public var numberOfCardsLeftInDeck: Int {
        return shoe.numberOfCardsLeftInDeck
    }
    
    
    public init(shoe: Shoe = Shoe(numberOfDecks: 2, includeJokers: true, shuffler: {$0.shuffle()}), discardPile: DiscardPile = DiscardPile()) {
        self.shoe = shoe
        self.discardPile = discardPile
    }
    
    public mutating func draw() -> Card? {
        if shoe.isEmpty {
                // 1. Grab everything from the discard pile except the top card
            guard let cardsToRecycle = discardPile.flush() else {return nil}
                // 2. Put them back in the shoe
            shoe.refill(with: cardsToRecycle, shuffle: true)
        }
        
            // 3. We can now safely force-unwrap or return non-optionally
            // (Assuming a standard game where you can't run out of cards entirely)
        return shoe.drawCardFromShoe()!
    }
    
    public mutating func deal(to players: inout [Player], cardCount: Int) throws {
        for _ in 0..<cardCount {
            for i in 0..<players.count {
                if let card = draw() {
                    players[i].hand.add(card)
                } else {
                    throw DealError.didNotPassOutAllcards
                }
            }
        }
        
        if let card = draw() {
            discardPile.push(card)
        } else {
            throw DealError.didNotPutCardOnDiscardPile
        }
    }
    
    public mutating func addCardToDiscardPile(card: Card) {
        discardPile.push(card)
    }
}

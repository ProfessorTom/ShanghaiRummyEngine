//
//  DealerTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Testing
import PlayingCards
@testable import ShanghaiRummyEngine

@Suite struct DealerTest {
    struct draw {
        @Test func noMoreCardsLeftInShoeDiscardPileHasEnoughCardsToFlush() {
            let shoe = Shoe(numberOfDecks: 0, includeJokers: false, shuffler: { cards in
                return
            })
            
            var discardPile = DiscardPile()
            
            let bigJoker = Card.joker(.big)
            let queenOfHearts = Card.standard(pip: .queen, suit: .hearts)
            
            // simulate the Queen of Hearts being discarded on top of the Big Joker.
            // so we'll keep the Queen of Hearts on top of the discard pile and
            // take the bigJoker and put it back in the Shoe
            discardPile.push(bigJoker)
            discardPile.push(queenOfHearts)
            
            var dealer = Dealer(shoe: shoe, discardPile: discardPile)
            let card = dealer.draw()
            #expect(card == bigJoker)
        }
        
        @Test func noMoreCardsLeftInShoeDiscardPileDoesNOTHaveEnoughCardsToFlush() {
            let shoe = Shoe(numberOfDecks: 0, includeJokers: false, shuffler: { cards in
                return
            })
            
            var discardPile = DiscardPile()
            
            
            let queenOfHearts = Card.standard(pip: .queen, suit: .hearts)
            discardPile.push(queenOfHearts)
            
            var dealer = Dealer(shoe: shoe, discardPile: discardPile)
            let card = dealer.draw()
            #expect(card == nil)
        }
    }

    struct deal {
        @Test func dealCorrectNumberOfCardsToPlayers() throws {
            var players = [
                Player(name: "Tom"), Player(name: "Bob"), Player(name: "Krystal")
            ]
            
            var dealer = Dealer()
            try dealer.deal(to: &players, cardCount: 7)
            #expect(players.allSatisfy({$0.hand.cards.count == 7}))
        }
        
        @Test func addsCardToDiscardPile() throws {
            var players = [
                Player(name: "Tom"), Player(name: "Bob"), Player(name: "Krystal")
            ]
            
            var dealer = Dealer()
            #expect(dealer.topCardOfDiscardPile == nil)
            
            try dealer.deal(to: &players, cardCount: 7)
            #expect(dealer.topCardOfDiscardPile != nil)
            
            let usedCardCount = (7 * 3) + 1
            let twoDecksWithJokers = (52 * 2) + 4
            #expect(dealer.numberOfCardsLeftInDeck == (twoDecksWithJokers - usedCardCount))
        }
    }
    
    struct topOfDiscardPileTests {
        @Test func emptyDiscardPile() {
            let dealer = Dealer()
            #expect(dealer.numberOfCardsInDiscardPile == 0)
            
            let card = dealer.topCardOfDiscardPile
            #expect(card == nil)
        }
        
        @Test func discardPileHasCards() {
            var dealer = Dealer()
            #expect(dealer.numberOfCardsInDiscardPile == 0)
            
            var cards = [Card]()
            
            for _ in 0..<3 {
                cards.append(dealer.draw()!)
                dealer.addCardToDiscardPile(card: cards.last!)
            }
            
            let card = dealer.topCardOfDiscardPile
            #expect(card == cards.last)
        }
    }

}

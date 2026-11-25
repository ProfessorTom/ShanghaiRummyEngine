//
//  File.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Testing
import Foundation
import PlayingCards
@testable import ShanghaiRummyEngine

@Suite struct HandTests {
    struct scoreTests {
        @Test func scoreAllCards() {
            var hand = Hand()
            
                // add one of every card in a deck including jokers
            let deckWithJokers = Deck.generateStandard52Cards(includeJokers: true)
            hand.add(deckWithJokers)
            
            // score will be 4 * each pip + 50 * 2 (jokers)
            
            /*
             Jokers * 2 = 100
             A * 4 = 60
             2 * 4 = 8
             3 * 4 = 12
             4 * 4 = 16
             5 * 4 = 20
             6 * 4 = 24
             7 * 4 = 28
             8 * 4 = 32
             9 * 4 = 36
             10 * 4 = 40
             J * 4 = 40
             Q * 4 = 40
             K * 4 = 40
             
             Total: 496
             */
            #expect(hand.score == 496)
        }
        
        // scoring empty hands are for when a player is floating
        // and also when the player is the one to go out. This will
        // allow us to put all players in a loop and calculate their
        // scores
        @Test func scoreEmpyHand() {
            let hand = Hand()
            #expect(hand.score == 0)
        }
    }
    
    struct resetTests {
        @Test func reset() {
            var hand = Hand()
            let expectedHand = Hand()
            #expect(hand == expectedHand)

            hand.add(Card.joker(.little))
            #expect(hand != expectedHand)
            
            hand.reset()
            #expect(hand == expectedHand)
        }
    }
}

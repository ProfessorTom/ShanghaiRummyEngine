//
//  SRSetTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Testing
import PlayingCards
@testable import ShanghaiRummyEngine

@Suite public struct SRSetTests {
    struct isValid {
        @Test func lessThanThreeCards() {
            let set = SRSet(cards: [])
            #expect(set.isValid == false)
        }
        
        @Test func notASet() {
            let cards = [
                Card.standard(pip: .three, suit: .clubs),
                Card.standard(pip: .four, suit: .hearts),
                Card.standard(pip: .five, suit: .diamonds)
            ]
            let set = SRSet(cards: cards)
            #expect(set.isValid == false)
        }
        
        @Test func threeOfAKindMinimum() {
            let cards = [
                Card.standard(pip: .three, suit: .clubs),
                Card.standard(pip: .three, suit: .hearts),
                Card.standard(pip: .three, suit: .diamonds)
            ]
            let set = SRSet(cards: cards)
            #expect(set.isValid == true)
        }
        
        @Test func moreThanThreeOfAKind() {
            let cards = [
                Card.standard(pip: .three, suit: .spades),
                Card.standard(pip: .three, suit: .clubs),
                Card.standard(pip: .three, suit: .hearts),
                Card.standard(pip: .three, suit: .diamonds)
            ]
            let set = SRSet(cards: cards)
            #expect(set.isValid == true)
        }
        
        @Test func setWithaJoker() {
            let cards = [
                Card.standard(pip: .three, suit: .clubs),
                Card.joker(.little),
                Card.standard(pip: .three, suit: .diamonds)
            ]
            let set = SRSet(cards: cards)
            #expect(set.isValid == true)
        }
        
        @Test func setWithMultipleJokers() {
            let cards = [
                Card.standard(pip: .three, suit: .clubs),
                Card.joker(.little),
                Card.joker(.little),
                Card.standard(pip: .three, suit: .diamonds)
            ]
            let set = SRSet(cards: cards)
            #expect(set.isValid == true)
        }
    }
}

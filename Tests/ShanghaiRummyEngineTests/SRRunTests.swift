//
//  SRRunTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Testing
import PlayingCards
@testable import ShanghaiRummyEngine

@Suite struct SRRunTests {
    struct isValid {
        @Test func lessThanFourCards() {
            let cards = [
                Card.joker(.little),
                Card.standard(pip: .two, suit: .clubs)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        @Test func fourCardsDifferentSuits() {
            let cards = [
                Card.joker(.little),
                Card.standard(pip: .two, suit: .clubs),
                Card.standard(pip: .three, suit: .clubs),
                Card.standard(pip: .four, suit: .diamonds)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        @Test func validRunNoJokers() {
            let cards = [
                Card.standard(pip: .two, suit: .clubs),
                Card.standard(pip: .three, suit: .clubs),
                Card.standard(pip: .four, suit: .clubs),
                Card.standard(pip: .five, suit: .clubs)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunNoJokersBecomesInvalidWithExtraPip() {
            let cards = [
                Card.standard(pip: .ten, suit: .clubs),
                Card.standard(pip: .jack, suit: .clubs),
                Card.standard(pip: .jack, suit: .clubs),
                Card.standard(pip: .queen, suit: .clubs),
                Card.standard(pip: .king, suit: .clubs)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        @Test func validRunAceLow() {
            let cards = [
                Card.standard(pip: .ace, suit: .spades),
                Card.standard(pip: .two, suit: .spades),
                Card.standard(pip: .three, suit: .spades),
                Card.standard(pip: .four, suit: .spades),
                
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunAceHigh() {
            let cards = [
                Card.standard(pip: .ace, suit: .hearts),
                Card.standard(pip: .king, suit: .hearts),
                Card.standard(pip: .queen, suit: .hearts),
                Card.standard(pip: .jack, suit: .hearts),
                
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validPipsForRunDifferentSuits() {
            let cards = [
                Card.standard(pip: .ace, suit: .hearts),
                Card.standard(pip: .king, suit: .diamonds),
                Card.standard(pip: .queen, suit: .hearts),
                Card.standard(pip: .jack, suit: .hearts),
                
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        @Test func invalidRunAceWrapAround() {
            let cards = [
                Card.standard(pip: .king, suit: .spades),
                Card.standard(pip: .ace, suit: .spades),
                Card.standard(pip: .two, suit: .spades),
                Card.standard(pip: .three, suit: .spades)
            ]
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        // MARK: - Joker isValid() tests
        @Test func validRunWithSingleJokerMidSequence() {
            let cards = [
                Card.standard(pip: .eight, suit: .diamonds),
                Card.standard(pip: .nine, suit: .diamonds),
                Card.joker(.little),
                Card.standard(pip: .jack, suit: .diamonds)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunWithMultipleJokersMidSequence() {
            let cards = [
                Card.standard(pip: .eight, suit: .diamonds),
                Card.joker(.big),
                Card.joker(.little),
                Card.standard(pip: .jack, suit: .diamonds)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunAceLowJoker() {
            let cards = [
                Card.joker(.big),
                Card.standard(pip: .two, suit: .spades),
                Card.standard(pip: .three, suit: .spades),
                Card.standard(pip: .four, suit: .spades),
                
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunAceHighJoker() {
            let cards = [
                Card.joker(.little),
                Card.standard(pip: .king, suit: .hearts),
                Card.standard(pip: .queen, suit: .hearts),
                Card.standard(pip: .jack, suit: .hearts),
                
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunAllJokers() {
            let cards = [
                Card.joker(.big),
                Card.joker(.little),
                Card.joker(.big),
                Card.joker(.little)
            ]
            let run = SRRun(cards: cards)
            #expect(run.isValid == true)
        }
        
        @Test func validRunWithJokersBecomesInvalidWithExtraPip() {
            let cards = [
                Card.standard(pip: .ten, suit: .clubs),
                Card.joker(.big),
                Card.standard(pip: .queen, suit: .clubs),
                Card.standard(pip: .king, suit: .clubs),
                Card.standard(pip: .king, suit: .clubs)
            ]
            
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
        
        @Test func invalidRunNotEnoughJokersForGaps() {
            let cards = [
                Card.standard(pip: .two, suit: .clubs),
                Card.joker(.little), // Acts as 3
                // Missing 4 and 5
                Card.standard(pip: .six, suit: .clubs)
            ]
            let run = SRRun(cards: cards)
            #expect(run.isValid == false)
        }
    }
}

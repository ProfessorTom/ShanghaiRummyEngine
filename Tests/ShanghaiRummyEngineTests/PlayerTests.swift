//
//  PlayerTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/24/26.
//

import Testing
@testable import ShanghaiRummyEngine
import PlayingCards

@Suite struct PlayerTests {
    struct defaults {
        @Test func name() {
            let name = "some name"
            let player = Player(name: name)
            #expect(player.name == name)
        }
        
        @Test func emptyHand() {
            let player = Player(name: "G I Jane")
            #expect(player.hand == Hand())
        }
        
        @Test func scoreIsZero() {
            let player = Player(name: "Fred Smith")
            #expect(player.score == 0)
        }
        
        @Test func numberOfBuysLeft() {
            let player = Player(name: "G I Joe")
            #expect(player.numberOfBuysLeft == 3)
        }
    }
    
    struct numberOfBuys {
        @Test func cantDecrementPastZero() {
            var player = Player(name: "player")
            #expect(player.numberOfBuysLeft == 3)
            
            for _ in 0..<4 {
                player.decrementNumberOfBuys()
            }
            #expect(player.numberOfBuysLeft == 0)
        }
        
        @Test func resetNumberOfBuys() {
            var player = Player(name: "player")
            #expect(player.numberOfBuysLeft == 3)
            
            player.decrementNumberOfBuys()
            #expect(player.numberOfBuysLeft == 2)

            player.resetNumberOfBuys()
            #expect(player.numberOfBuysLeft == 3)
        }
    }
    
    struct resetHandTests {
        @Test func resetHand() {
            var player = Player(name: "Player")
            let expectedHand = Hand()
            #expect(player.hand == expectedHand)
            
            player.hand.add(Card.standard(pip: .ten, suit: .hearts))
            #expect(player.hand != expectedHand)
            
            player.resetHand()
            #expect(player.hand == expectedHand)
        }
        
        @Test func resettingHandDoesNotChangeScore() {
            var player = Player(name: "Player")
            #expect(player.score == 0)
            
            player.hand.add(Card.standard(pip: .king, suit: .diamonds))
            player.addHandScoreToPlayersScore()
            #expect(player.score == 10)
            
            player.resetHand()
            #expect(player.score == 10)
        }
    }

    struct scoreTests {
        struct addHandScoreToPlaeyrScoreTests {
            @Test func addHandScoreToPlayerScore() {
                var player = Player(name: "Player")
                #expect(player.score == 0)
                
                player.hand.add(Card.standard(pip: .two, suit: .clubs))
                #expect(player.score == 0)
                
                player.addHandScoreToPlayersScore()
                #expect(player.score == 2)
            }
            
            @Test func addHandScoreToPlayerScoreMulitpleCalls() {
                var player = Player(name: "Player")
                #expect(player.score == 0)
                
                player.hand.add(Card.standard(pip: .two, suit: .clubs))
                #expect(player.score == 0)
                
                player.addHandScoreToPlayersScore()
                #expect(player.score == 2)
                
                player.addHandScoreToPlayersScore()
                #expect(player.score == 4)
            }
        }
        
        struct resetScoreTests {
            @Test func resetScore() {
                var player = Player(name: "Player")
                #expect(player.score == 0)
                
                player.hand.add(Card.standard(pip: .queen, suit: .hearts))
                player.addHandScoreToPlayersScore()
                #expect(player.score == 10)
                
                player.resetScore()
                #expect(player.score == 0)
            }
        }
    }

}


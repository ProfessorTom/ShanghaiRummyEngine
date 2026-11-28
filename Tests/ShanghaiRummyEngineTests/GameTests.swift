//
//  GameTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/25/26.
//

import Testing
import Foundation
import PlayingCards
@testable import ShanghaiRummyEngine

@Suite struct GameTests {
    static var testingPlayers: [Player] {
        [
            Player(name: "Bob"),
            Player(name: "Tom"),
            Player(name: "Krystal")
        ]
    }
    
    struct intialization {
        @Test func gameInitializationThrowsWhenEmpty() {
            #expect(throws: PlayerCountError.noPlayers) {
                _ = try Game(players: [])
            }
        }
        
        @Test func gameInitializationThrowsWhenArrayIsLessThan3Players() {
            #expect(throws: PlayerCountError.notEnoughPlayers(count: 2)) {
                _ = try Game(players: [
                    Player(name: "foo"),
                    Player(name: "bar")
                ])
            }
        }
        
        @Test func gameInitializationThrowsWhenArrayIsGreaterThan6Players() {
            var players: [Player] = []
            
            for _ in 0..<3 {
                players += GameTests.testingPlayers
            }
            
            #expect(throws: PlayerCountError.tooManyPlayers(count: 9)) {
                _ = try Game(players: players)
            }
        }
        
        struct defaults {
            @Test func state() throws {
                let game = try Game(players: GameTests.testingPlayers)
                #expect(game.state == .notStarted)
            }
            
            @Test func round() throws {
                let game = try Game(players: GameTests.testingPlayers)
                #expect(game.round == Round.twoSets)
            }
        }
        
    }
    
    struct startGame {
        @Test func startGameChangesGameStateToPlaying() throws {
            let players = GameTests.testingPlayers
            var game = try Game(players: players)
            #expect(game.state == .notStarted)
            
            try game.startGame(players[1])
            #expect(game.state == .playing)
        }
        
        @Test func startGameSetsStartingPlayer() throws {
            let players = GameTests.testingPlayers
            var game = try Game(players: players)
            #expect(game.state == .notStarted)
            
            try game.startGame(players[1])
            #expect(game.gameStarterIndex == 1)
        }
        
        @Test func startGameSetsRoundStarter() throws {
            let players = GameTests.testingPlayers
            var game = try Game(players: players)
            #expect(game.roundStarterIndex == nil)
            
            try game.startGame(players[2])
            #expect(game.gameStarterIndex == 2)
        }
    }
    
    struct endGame {
        @Test func endGameChangesStateToGameOver() throws {
            var game = try Game(players: GameTests.testingPlayers)
            #expect(game.state == .notStarted)

            game.endGame()
            #expect(game.state == .gameOver)
        }
    }
    
    struct startRound {
        @Test func startRoundChangesGameStateToPlaying() throws {
            var game = try Game(players: GameTests.testingPlayers)
            #expect(game.state == .notStarted)
            
            try game.startRound()
            #expect(game.state == .playing)
        }
        
        func getNumberOfCardsDelt( game: inout Game) -> [Int] {
            let players = game.players
            
            var numberOfCardsDeltToPlayer = [Int]()
            
            for player in players {
                numberOfCardsDeltToPlayer.append(player.hand.cards.count)
            }
            
            return numberOfCardsDeltToPlayer
        }
        
        @Test func startRoundDealsToPlayers() throws {
            var game = try Game(players: GameTests.testingPlayers)
            
            var numberOfCardsDeltToPlayer = getNumberOfCardsDelt(game: &game)
            #expect(numberOfCardsDeltToPlayer.allSatisfy({$0 == 0}))
            
            try game.startRound()
            numberOfCardsDeltToPlayer = getNumberOfCardsDelt(game: &game)
            #expect(numberOfCardsDeltToPlayer.allSatisfy({$0 == Round.twoSets.cardsToDeal}))
        }
    }
    
    struct endRound {
        @Test func roundSequence() throws {
            var game = try Game(players: GameTests.testingPlayers)
            
            let expectedRounds = Array(Round.allCases.dropFirst())
            var rounds = [Round]()
            
            for _ in 0..<expectedRounds.count {
                game.endRound()
                rounds.append(game.round)
            }
            
            #expect(rounds == expectedRounds)
        }
        
        @Test func gameStaus() throws {
            var game = try Game(players: GameTests.testingPlayers)
            
            let expectedStates = [
                GameState.notStarted,
                GameState.notStarted,
                GameState.notStarted,
                GameState.notStarted,
                GameState.notStarted,
                GameState.notStarted,
                GameState.gameOver,
            ]
            var states = [GameState]()
            
            for _ in 0..<expectedStates.count {
                game.endRound()
                states.append(game.state)
            }
            
            #expect(states == expectedStates)
        }
        
        @Test func roundStarterAndCurrentPlayerIndex() throws {
            let players = GameTests.testingPlayers
            var game = try Game(players: players)
            let startingIndex = 1
            
            try game.startGame(players[startingIndex])
            #expect(game.roundStarterIndex == startingIndex)
            
            try game.startRound() // we probably don't need this line, but as `startRound()` matures, we'll likely need it to keep class invariants
            game.endRound()
            var indexes = [
                game.roundStarterIndex,
                game.currentPlayerIndex
            ]
            #expect(indexes.allSatisfy {$0 == startingIndex + 1})
            
            // wrap-arround after we've been trough all player index
            try game.startRound() // we probably don't need this line either, but...
            game.endRound()
            indexes = [
                game.roundStarterIndex,
                game.currentPlayerIndex
            ]
            #expect(indexes.allSatisfy {$0 == 0})
        }
    }
    
    struct declareWinners {
        @Test func singleWinner() throws {
            var players = GameTests.testingPlayers
            
            players[1].hand.add(Card.joker(.little))
            players[0].hand.add(Card.standard(pip: .king, suit: .spades))
            players[2].hand.add(Card.standard(pip: .six, suit: .spades))
            
            for i in players.indices {
                players[i].addHandScoreToPlayersScore()
            }
            
            let game = try Game(players: players)
            let winners = try game.declareWinners()
            #expect(winners == [players[2]])
        }
        
        @Test func multipleWinner() throws {
            var players = GameTests.testingPlayers
            
            players[1].hand.add(Card.joker(.little))
            players[0].hand.add(Card.standard(pip: .eight, suit: .hearts))
            players[2].hand.add(Card.standard(pip: .eight, suit: .clubs))
            
            for i in players.indices {
                players[i].addHandScoreToPlayersScore()
            }
            
            let game = try Game(players: players)
            let winners = try game.declareWinners()
            let expectedWinners = [
                players[0],
                players[2],
            ]
            #expect(winners == expectedWinners)
        }
    }
    
    struct topOfDiscardPileTests {
        @Test func discardPileIsEmpty() throws {
            let game = try Game(players: GameTests.testingPlayers)
            #expect(game.dealer.numberOfCardsInDiscardPile == 0)
            
            let card = game.topCardOfDiscardPlie()
            #expect(card == nil)
        }
        
        @Test func discardPileHasCards() throws {
            var game = try Game(players: GameTests.testingPlayers)
            #expect(game.dealer.numberOfCardsInDiscardPile == 0)
            
            var cards = [Card]()
            
            for _ in 0..<3 {
                cards.append(game.dealer.draw()!)
                game.dealer.addCardToDiscardPile(card: cards.last!)
            }
            
            let card = game.dealer.topCardOfDiscardPile
            #expect(card == cards.last)
        }
    }
}

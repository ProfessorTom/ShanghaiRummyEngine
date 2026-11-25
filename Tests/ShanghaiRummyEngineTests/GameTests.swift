//
//  GameTests.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/25/26.
//

import Testing
import Foundation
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
        @Test func startGameChangesGameState() throws {
            var game = try Game(players: GameTests.testingPlayers)
            #expect(game.state == .notStarted)
            
            game.startGame()
            #expect(game.state == .playing)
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
}


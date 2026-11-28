//
//  Player.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Foundation
import PlayingCards

public struct Player: CustomStringConvertible, Codable, Equatable, Identifiable, Sendable {
    public let name: String
    public let id: UUID
    public var hand = Hand()
    public private(set) var score: Int = 0
    public private(set) var numberOfBuysLeft: Int = 0 {
        didSet {
                // If it ever drops below 0, force it back to 0
            if numberOfBuysLeft < 0 {
                numberOfBuysLeft = 0
            }
        }
    }
    
    public init(name: String) {
        self.name = name
        self.id = UUID()
        resetNumberOfBuys()
    }
    
    // MARK: - Buy functionality
    public mutating func resetNumberOfBuys() {
        numberOfBuysLeft = 3
    }
    
    public mutating func decrementNumberOfBuys() {
        numberOfBuysLeft -= 1
    }
    
    // MARK: - score functions
    public mutating func resetScore() {
        self.score = 0
    }
    
    public mutating func addHandScoreToPlayersScore() {
        self.score += self.hand.score
    }
    
    public mutating func resetHand() {
        self.hand.reset()
    }
    
    public var description: String {
        """
        Name: \(name)
        Score: \(score)
        Number of Buys Left: \(numberOfBuysLeft)
        hand: \(hand.cards)
        """
    }
}

import Playgrounds
#Playground {
    var player = Player(name:"Jones")
    player.hand.add([Card.joker(.big)])
    print(player)
}


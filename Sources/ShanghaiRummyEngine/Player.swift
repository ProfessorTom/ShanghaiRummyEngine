//
//  Player.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/16/26.
//

import Foundation
import PlayingCards

public struct Player: CustomStringConvertible, Codable {
    public let name: String
    public var hand = Hand()
    public var score: Int {
        hand.score
    }
    
    public var description: String {
        """
        Name: \(name)
        Score: \(score)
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

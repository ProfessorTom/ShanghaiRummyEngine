//
//  PlayerError.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/26/26.
//

import Foundation

public enum PlayerError: LocalizedError, Equatable, Sendable {
    case playerDoesNotExist(player: Player)
    
    public var errorDescription: String? {
        switch self {
        case .playerDoesNotExist(let player):
            return String(
                localized: "Player \(String(describing: player)) does not exist.",
                comment: "Player didn't exist when we looked them up")
        }
    }
}

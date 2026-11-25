//
//  PlayerCountError.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/25/26.
//

import Foundation

public enum PlayerCountError: LocalizedError, Equatable {
    case noPlayers
    case notEnoughPlayers (count: Int)
    case tooManyPlayers (count: Int)
    
    public var errorDescription: String? {
        switch self {
        case .noPlayers:
            return String(
                localized: "A game cannot be started with zero players.",
                comment: "Error when player array is empty")
        case .notEnoughPlayers(let count):
             return String(
                localized: "Expected at least 3 players, but was given \(count).",
                comment: "Error for insufficient players")
        case .tooManyPlayers(let count):
            return String(
                localized: "Expected at leas than 6 players, but was given \(count).",
                comment: "Error for too many players")
        }
    }
}

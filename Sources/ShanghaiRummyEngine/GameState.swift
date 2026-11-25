//
//  GameState.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/24/26.
//

public enum GameState: Int, CaseIterable, Codable {
    case notStarted
    case playing
    case gameOver
    
    var description: String {
        switch self {
        case .notStarted:
            return "not started"
        case .playing:
            return "playing"
        case .gameOver:
            return "game over"
        }
    }
}

//
//  DealError.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/26/26.
//

import Foundation

public enum DealError: LocalizedError, Equatable {
    case didNotPassOutAllcards
    case didNotPutCardOnDiscardPile
    
    public var errorDescription: String? {
        switch self {
        case .didNotPassOutAllcards:
            return String(
                localized: "A round could not be started because the Dealer couldn't pass out the requiste number of cards to each player.",
                comment: "Error when Dealer wasn't able to deal out enough cards for a round to each player.")
        case .didNotPutCardOnDiscardPile:
            return String(
                localized: "A round could not be started because the Dealer couldn't draw an addtion card to place on the DiscardPile to start the round.",
                comment: "Error when Dealer wasn't able to draw the next card to go on the `DiscardPile` after dealing to all players in the round.")
        }
    }
}

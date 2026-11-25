import Foundation

public struct Game: Codable, Identifiable {
    var dealer: Dealer
    var players: [Player]
    public let id: UUID
    public var round: Round
    public var state: GameState
    
    public init(dealer: Dealer = Dealer(), players: [Player] = [Player]()) {
        self.id = UUID()
        
        self.dealer = dealer
        self.players = players
        self.state = .notStarted
        self.round = .twoSets
    }
    
    public mutating func startRound(numberOfCardsToDeal: Int = 11) {
            /// The Game passes the players to the dealer to be dealt to
            /// and we default to 11 cards because that is the only repeatable
            /// numbrer of cards that are dealt (the lst three rounds)
        dealer.deal(to: &players, cardCount: numberOfCardsToDeal)
    }
}

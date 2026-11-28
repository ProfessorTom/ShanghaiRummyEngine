import Foundation
import PlayingCards
import Playgrounds

public struct Game: Codable, Identifiable {
    var dealer: Dealer
    var players: [Player]
    public let id: UUID
    
    public private(set) var round: Round
    public private(set) var state: GameState
    
    private(set) var gameStarterIndex: Int?
    private(set) var roundStarterIndex: Int?
    private(set) var currentPlayerIndex: Int?
    
    
    public init(dealer: Dealer = Dealer(), players: [Player]) throws {
        self.id = UUID()
        
        switch players.count {
        case 0:
            throw PlayerCountError.noPlayers
        case 1..<3:
            throw PlayerCountError.notEnoughPlayers(count: players.count)
        case let count where count > 6: // I might allow more players with more decks. But 6 is really pushing it
            throw PlayerCountError.tooManyPlayers(count: count)
        default:
            break // Valid player count
        }
        
        self.players = players
        self.dealer = dealer
        self.state = .notStarted
        self.round = .twoSets
    }
    
        // MARK: - Game functions
    public mutating func startGame(_ startingPlayer: Player) throws {
        self.gameStarterIndex = try calculateFirstPlayerIndex(player: startingPlayer)
        self.roundStarterIndex = self.gameStarterIndex
        self.currentPlayerIndex = self.gameStarterIndex
        
        self.state = .playing
    }
    
    public mutating func endGame() {
        self.state = .gameOver
    }
    
    public func declareWinners() throws -> [Player] {
        guard let lowestScore = players.map(\.score).min() else {
            throw PlayerCountError.noPlayers
        }
        
        return players.filter { $0.score == lowestScore }
    }
    
        // MARK: - private Game functions
    private func calculateFirstPlayerIndex(player: Player) throws -> Int {
        guard let index = players.firstIndex(where: { $0.id == player.id }) else { throw PlayerError.playerDoesNotExist(player: player)}
        return index
    }
    
        // MARK: - Round functions
    public mutating func startRound() throws {
        self.state = .playing
            // The Game passes the players to the dealer to be dealt to
        try dealer.deal(to: &players, cardCount: round.cardsToDeal)
    }
    
    public mutating func endRound() {
            // Game logic decides what happens next
        if let nextRound = round.next() {
            self.round = nextRound
            
            if let currentIndex = self.roundStarterIndex {
                let nextIndex = (currentIndex + 1) % players.count
                self.roundStarterIndex = nextIndex
                self.currentPlayerIndex = self.roundStarterIndex
            }
        } else {
            endGame()
        }
    }
    
    public func topCardOfDiscardPlie() -> Card? {
        return dealer.topCardOfDiscardPile
    }
}
}

//
//  Round.swift
//  ShanghaiRummyEngine
//
//  Created by Tomas Gallucci on 11/24/26.
//


public enum Round: Int, CaseIterable, Codable {
    case twoSets = 1
    case oneSetOneRun
    case twoRuns
    case twoSetsOneRun
    case twoRunsOneSet
    case threeSets
    case threeRuns
    
    // A helpful computed property for your UI
    public var description: String {
        switch self {
        case .twoSets: return "2 Sets"
        case .oneSetOneRun: return "1 Set, 1 Run"
        case .twoRuns: return "2 Runs"
        case .twoSetsOneRun: return "2 Sets, 1 Run"
        case .twoRunsOneSet: return "2 Runs, 1 Set"
        case .threeSets: return "3 Sets"
        case .threeRuns: return "3 Runs"
        }
    }
    
    public var cardsToDeal: Int {
        switch self {
        case .twoSets:        return 7
        case .oneSetOneRun:   return 8
        case .twoRuns:        return 9
        case .twoSetsOneRun:  return 10
        case .twoRunsOneSet, .threeSets, .threeRuns:
            return 11
        }
    }
    
    // Easily advance to the next round
    public func next() -> Round? {
        let allCases = Round.allCases
        guard let currentIndex = allCases.firstIndex(of: self),
              currentIndex + 1 < allCases.count else {
            return nil // Game over!
        }
        return allCases[currentIndex + 1]
    }
}

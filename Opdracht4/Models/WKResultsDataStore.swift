//
//  WKResultsDataStore.swift
//  Opdracht4
//
//  Created by Jens Debakker on 21/10/2025.
//

import Foundation

@Observable
class WKDataStore {
    var results: [WKResult] = []
    
    init() {
        loadData()
    }
    

    func loadData() {
        self.results = load("WKResultsQatar.json")
    }
    

    func getAllTeams() -> [String] {
        let filtered = results.filter{$0.group != nil }
        
        let allTeams = filtered.flatMap { [$0.homeTeam, $0.awayTeam] }
        
        return Array(Set(allTeams)).sorted()
    }
    
    /// Returns all unique stadium locations
    func getAllLocations() -> [String] {
        let allLocations = results.map { $0.location }
        
        return Array(Set(allLocations)).sorted()
    }
}

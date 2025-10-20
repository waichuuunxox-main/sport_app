//import Foundation

struct MatchData: Codable {
    let homeTeam: String
    let awayTeam: String
    let matchTime: Date

    static var placeholder: MatchData {
        MatchData(homeTeam: "Team A", awayTeam: "Team B", matchTime: Date())
    }
}//  MatchData.swift
//  Runner
//
//  Created by Maksim Wai on 20/10/2025.
//


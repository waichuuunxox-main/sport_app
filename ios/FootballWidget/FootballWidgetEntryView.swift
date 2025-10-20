//import SwiftUI

struct FootballWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading) {
            Text("\(entry.match.homeTeam) vs \(entry.match.awayTeam)")
                .font(.headline)
            Text(entry.match.matchTime, style: .time)
                .font(.caption)
        }
        .padding()
    }
}//  FootballWidgetEntryView.swift
//  Runner
//
//  Created by Maksim Wai on 20/10/2025.
//


import WidgetKit

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> MatchEntry {
        MatchEntry(date: Date(), match: .placeholder)
    }

    func getSnapshot(in context: Context, completion: @escaping (MatchEntry) -> ()) {
        let entry = MatchEntry(date: Date(), match: .placeholder)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MatchEntry>) -> ()) {
        let match = loadMatchFromSharedContainer()
        let entry = MatchEntry(date: Date(), match: match)
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }

    func loadMatchFromSharedContainer() -> MatchData {
        let containerURL = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.com.maksim.football")
        let fileURL = containerURL?.appendingPathComponent("match.json")

        guard let data = try? Data(contentsOf: fileURL!),
              let match = try? JSONDecoder().decode(MatchData.self, from: data) else {
            return .placeholder
        }
        return match
    }
}//
//  Provider.swift
//  Runner
//
//  Created by Maksim Wai on 20/10/2025.
//


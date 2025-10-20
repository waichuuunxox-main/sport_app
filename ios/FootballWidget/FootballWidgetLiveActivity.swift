//
//  FootballWidgetLiveActivity.swift
//  FootballWidget
//
//  Created by Maksim Wai on 20/10/2025.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct FootballWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct FootballWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FootballWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension FootballWidgetAttributes {
    fileprivate static var preview: FootballWidgetAttributes {
        FootballWidgetAttributes(name: "World")
    }
}

extension FootballWidgetAttributes.ContentState {
    fileprivate static var smiley: FootballWidgetAttributes.ContentState {
        FootballWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: FootballWidgetAttributes.ContentState {
         FootballWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: FootballWidgetAttributes.preview) {
   FootballWidgetLiveActivity()
} contentStates: {
    FootballWidgetAttributes.ContentState.smiley
    FootballWidgetAttributes.ContentState.starEyes
}

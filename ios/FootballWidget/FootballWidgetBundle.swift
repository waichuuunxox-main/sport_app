//
//  FootballWidgetBundle.swift
//  FootballWidget
//
//  Created by Maksim Wai on 20/10/2025.
//

import WidgetKit
import SwiftUI

@main
struct FootballWidgetBundle: WidgetBundle {
    var body: some Widget {
        FootballWidget()
        FootballWidgetControl()
        FootballWidgetLiveActivity()
    }
}

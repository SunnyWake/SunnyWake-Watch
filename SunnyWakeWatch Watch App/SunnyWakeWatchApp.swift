//
//  SunnyWakeWatchApp.swift
//  SunnyWakeWatch Watch App
//
//  Created by 邱树岭 on 2025/12/29.
//

import SwiftUI

@main
struct SunnyWakeWatch_Watch_AppApp: App {
    var body: some Scene {
        WindowGroup {
            WaterTrackerView()
        }
    }
}

#Preview {
    WaterTrackerView()
}

//
//  HealthKitAppApp.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 27/02/26.
//

import SwiftUI

@main
struct HealthKitAppApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .preferredColorScheme(.dark)
        }
    }
}

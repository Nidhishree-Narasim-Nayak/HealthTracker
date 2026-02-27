//
//  WeeklyHealth.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 28/02/26.
//

import Foundation

struct WeeklyHealth: Identifiable {
    let id = UUID()
    let day: String
    let steps: Double
    let water: Double
}

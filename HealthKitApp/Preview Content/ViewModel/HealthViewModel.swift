//
//  HealthViewModel.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 27/02/26.
//

import SwiftUI

@MainActor
class HealthViewModel: ObservableObject {
    @Published var dailyHealth = DailyHealth(steps: 8230, calories: 2120, waterIntake: 3.0)
    let stepGoal = 10000.0
    let calorieGoal = 2500.0
    let waterGoal = 5.0
    
    func fetchHealthData() async {
        do {
            try await HealthKitManager.shared.requestAuthorization()
            
            async let steps = HealthKitManager.shared.fetchTodaySteps()
            async let calories = HealthKitManager.shared.fetchTodayCalories()
            async let water = HealthKitManager.shared.fetchTodayWater()
            
            let (todaySteps, todayCalories, todayWater) = try await (steps, calories, water)
            
            dailyHealth.steps = todaySteps
            dailyHealth.calories = todayCalories
            dailyHealth.waterIntake = todayWater
            
        } catch {
            print("HealthKit error: \(error.localizedDescription)")
        }
    }
    
    func addWater(amount: Double = 0.25) {
        dailyHealth.waterIntake += amount
        if dailyHealth.waterIntake > waterGoal {
            dailyHealth.waterIntake = waterGoal
        }
    }
}

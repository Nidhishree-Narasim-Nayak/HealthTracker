//
//  HealthKitManager.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 27/02/26.
//

import Foundation
import HealthKit

class HealthKitManager {
    static let shared = HealthKitManager()
    let healthStore = HKHealthStore()
    
    func fetchTodayWater() async throws -> Double {
        // Fetch in liters
        try await fetchQuantity(for: .dietaryWater, unit: HKUnit.liter())
    }
    
    func requestAuthorization() async throws {
        guard HKHealthStore.isHealthDataAvailable() else { return }
        
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let calorieType = HKQuantityType.quantityType(forIdentifier: .activeEnergyBurned)!
        
        try await withCheckedThrowingContinuation { continuation in
            healthStore.requestAuthorization(toShare: [], read: [stepType, calorieType]) { success, error in
                if success { continuation.resume() }
                else { continuation.resume(throwing: error ?? NSError(domain: "HealthKitAuth", code: 1)) }
            }
        }
    }
    
    func fetchTodaySteps() async throws -> Double {
        try await fetchQuantity(for: .stepCount)
    }
    
    func fetchTodayCalories() async throws -> Double {
        try await fetchQuantity(for: .activeEnergyBurned)
    }
    
    private func fetchQuantity(
        for identifier: HKQuantityTypeIdentifier,
        unit: HKUnit = .count()
    ) async throws -> Double {
        try await withCheckedThrowingContinuation { continuation in
            guard let type = HKQuantityType.quantityType(forIdentifier: identifier) else {
                continuation.resume(throwing: NSError(domain: "HealthKit", code: 1))
                return
            }
            
            let startOfDay = Calendar.current.startOfDay(for: Date())
            let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: Date())
            
            let query = HKStatisticsQuery(quantityType: type,
                                          quantitySamplePredicate: predicate,
                                          options: .cumulativeSum) { _, result, error in
                if let error = error { continuation.resume(throwing: error); return }
                
                let value: Double
                switch identifier{
                case .stepCount:
                    value = result?.sumQuantity()?.doubleValue(for: HKUnit.count()) ?? 0
                case .activeEnergyBurned:
                    value = result?.sumQuantity()?.doubleValue(for: HKUnit.kilocalorie()) ?? 0
                case .dietaryWater:
                    value = result?.sumQuantity()?.doubleValue(for: HKUnit.liter()) ?? 0
                default:
                    value = 0
                    
                }
                continuation.resume(returning: value)
            }
            
            healthStore.execute(query)
        }
    }
}

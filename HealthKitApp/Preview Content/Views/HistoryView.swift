//
//  HistoryView.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 28/02/26.
//


import SwiftUI
import Charts

struct HistoryView: View {
    
    let weeklyData: [WeeklyHealth] = [
        WeeklyHealth(day: "Mon", steps: 7200, water: 2.5),
        WeeklyHealth(day: "Tue", steps: 8400, water: 3.0),
        WeeklyHealth(day: "Wed", steps: 5600, water: 2.0),
        WeeklyHealth(day: "Thu", steps: 9100, water: 3.8),
        WeeklyHealth(day: "Fri", steps: 10000, water: 4.2),
        WeeklyHealth(day: "Sat", steps: 12000, water: 5.0),
        WeeklyHealth(day: "Sun", steps: 7600, water: 3.1)
    ]
    
    let stepGoal = 10000.0
    let waterGoal = 5.0
    
    var body: some View {
        NavigationStack {
            VStack {
                
                Text("Weekly Activity Overview")
                    .font(.title2)
                    .bold()
                    .padding(.top)
                
                Chart {
                    
                    // STEPS BARS
                    ForEach(weeklyData) { data in
                        BarMark(
                            x: .value("Day", data.day),
                            y: .value("Steps", data.steps)
                        )
                        .foregroundStyle(data.steps >= stepGoal ? .green : .blue)
                        .cornerRadius(6)
                    }
                    
                    // WATER LINE
                    ForEach(weeklyData) { data in
                        LineMark(
                            x: .value("Day", data.day),
                            y: .value("Water (L)", data.water * 2000) // scaled for visual balance
                        )
                        .foregroundStyle(.cyan)
                        .symbol(Circle())
                    }
                    
                    // STEP GOAL LINE
                    RuleMark(y: .value("Step Goal", stepGoal))
                        .foregroundStyle(.green.opacity(0.4))
                        .lineStyle(StrokeStyle(lineWidth: 2, dash: [5]))
                    
                    // WATER GOAL LINE (scaled)
                    RuleMark(y: .value("Water Goal", waterGoal * 2000))
                        .foregroundStyle(.cyan.opacity(0.4))
                        .lineStyle(StrokeStyle(lineWidth: 2, dash: [5]))
                }
                .frame(height: 350)
                .padding()
                
                Spacer()
            }
            .navigationTitle("History")
        }
    }
}

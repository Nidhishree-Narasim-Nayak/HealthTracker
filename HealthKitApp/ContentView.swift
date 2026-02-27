//
//  ContentView.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 27/02/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = HealthViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 25) {
                
                HealthCard(title: "Steps",
                           numericValue: vm.dailyHealth.steps,
                           displayValue: "\(Int(vm.dailyHealth.steps))",
                           total: vm.stepGoal,
                           systemImage: "figure.walk")
                
                HealthCard(title: "Calories",
                           numericValue: vm.dailyHealth.calories,
                           displayValue: "\(Int(vm.dailyHealth.calories)) kcal",
                           total: vm.calorieGoal,
                           systemImage: "flame.fill")
                
                HealthCard(title: "Water",
                           numericValue: vm.dailyHealth.waterIntake,
                           displayValue: String(format: "%.01f L", vm.dailyHealth.waterIntake),
                           total: vm.waterGoal,
                           systemImage: "drop.fill")
                
                Button(action: { vm.addWater() }) {
                    Text("Add 250ml Water")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Health Tracker")
            .task {
                await vm.fetchHealthData()
            }
        }
        .preferredColorScheme(.dark) // Force Dark Mode for portfolio screenshot
    }
}

//#Preview {
//    ContentView()
//}
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        Group {
//            ContentView()
//                .previewDisplayName("Light Mode")
//                .preferredColorScheme(.light)
//
//            ContentView()
//                .previewDisplayName("Dark Mode")
//                .preferredColorScheme(.dark)
//        }
//    }
//}

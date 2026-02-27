//
//  ProfileView.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 28/02/26.
//
import SwiftUI

struct ProfileView: View {
    
    @State private var profile = UserProfile()
    @State private var stepGoal: Double = 10000
    @State private var calorieGoal: Double = 2500
    @State private var waterGoal: Double = 5
    @State private var notificationsEnabled = true
    
    var body: some View {
        NavigationStack {
            Form {
                
                // MARK: - User Info Section
                Section(header: Text("Personal Info")) {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading) {
                            Text(profile.name)
                                .font(.headline)
                            Text("Age: \(profile.age)")
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // MARK: - Goals Section
                Section(header: Text("Daily Goals")) {
                    
                    // STEPS
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Label("Steps", systemImage: "figure.walk")
                            Spacer()
                            Text("\(Int(stepGoal))")
                                .bold()
                        }
                        
                        Slider(value: $stepGoal, in: 1000...20000, step: 500)
                            .tint(goalColor(current: stepGoal, max: 20000))
                        
                        Text("\(Int((stepGoal/20000)*100))% of max range")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    // CALORIES
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Label("Calories", systemImage: "flame.fill")
                            Spacer()
                            Text("\(Int(calorieGoal)) kcal")
                                .bold()
                        }
                        
                        Slider(value: $calorieGoal, in: 1500...5000, step: 100)
                            .tint(goalColor(current: calorieGoal, max: 5000))
                        
                        Text("\(Int((calorieGoal/5000)*100))% of max range")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    // WATER
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Label("Water", systemImage: "drop.fill")
                            Spacer()
                            Text("\(waterGoal, specifier: "%.1f") L")
                                .bold()
                        }
                        
                        Slider(value: $waterGoal, in: 1...10, step: 0.5)
                            .tint(goalColor(current: waterGoal, max: 10))
                        
                        Text("\(Int((waterGoal/10)*100))% of max range")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                // MARK: - Settings
                Section(header: Text("Settings")) {
                    Toggle("Enable Notifications", isOn: $notificationsEnabled)
                    
                    Button(role: .destructive) {
                        print("User logged out")
                    } label: {
                        Text("Log Out")
                    }
                }
                
                // MARK: - Achievements
                Section(header: Text("Achievements")) {
                    Label("First 10k Steps Day", systemImage: "figure.walk")
                    Label("Hydration Master", systemImage: "drop.fill")
                    Label("Calorie Crusher", systemImage: "flame.fill")
                }
            }
            .navigationTitle("Profile")
        }
    }
}

func goalColor(
    current: Double,
    max: Double
) -> Color {
    let progress = current / max
    
    switch progress {
    case 0..<0.5:
        return .red
    case 0.5..<0.8:
        return .orange
    default:
        return .green
    }
}

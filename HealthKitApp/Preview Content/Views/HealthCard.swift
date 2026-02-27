//
//  HealthCard.swift
//  HealthKitApp
//
//  Created by Nidhishree Nayak on 27/02/26.
//

import SwiftUI

struct HealthCard: View {
    var title: String
    var numericValue: Double
    var displayValue: String
    var total: Double
    var systemImage: String
    
    var body: some View {
        let progress = min(numericValue / total, 1.0)
        let color: Color = {
            switch progress {
            case 0..<0.5: return .red
            case 0.5..<0.8: return .orange
            default: return .green
            }
        }()
        
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: systemImage)
                    .foregroundColor(color)
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
            }
            
            Text(displayValue)
                .font(.title2)
                .bold()
                .foregroundColor(.primary)
            
            ProgressView(value: numericValue, total: total)
                .tint(color)
                .scaleEffect(x: 1, y: 2, anchor: .center)
                .animation(.easeOut(duration: 1), value: numericValue)
            
            Text("\(Int(progress*100))% of daily goal")
                .font(.caption)
                .foregroundColor(.secondary)
            
            if progress >= 1 {
                Text("🎉 Goal Achieved!")
                    .foregroundColor(color)
                    .bold()
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(color: .primary.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

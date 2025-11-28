//
//  SelectableOptionCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct SelectableOptionCard: View {
    
    let title: String
    let subtitle: String?
    let isSelected: Bool
    var textColor: Color?
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            
            Circle()
                .stroke(isSelected ? Color.blue : Color.cyan, lineWidth: 2)
                .overlay(
                    Circle()
                        .fill(isSelected ? Color.blue : Color.clear)
                        .padding(5)
                )
                .frame(width: 28, height: 28)
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text(title)
                    .foregroundColor(textColor ?? .primary)
                    .font(.system(size: 16, weight: .regular))
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .font(.system(size: 15))
                }
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.cyan.opacity(0.3), lineWidth: 1)
        )
        .cornerRadius(16)
    }
}

#Preview {
    VStack(spacing: 16) {
        SelectableOptionCard(title: "Beginner",
                             subtitle: "Just getting started",
                             isSelected: true)
        SelectableOptionCard(title: "Mental Perfromance and Minset",
                             subtitle: nil,
                             isSelected: false)
    }
    .padding()
}


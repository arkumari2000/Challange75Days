//
//  LargeButton.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 26/11/25.
//

import SwiftUI

enum LargeButtonStyle {
    case primary
    case secondary
}

enum LargeButtonIconPosition {
    case leading
    case trailing
    case none
}

struct LargeButton: View {
    var title: String
    var action: () -> Void
    var enabled: Bool = true
    
    var style: LargeButtonStyle = .primary
    var iconPosition: LargeButtonIconPosition = .trailing
    var iconName: String = "arrow.right"
    var fullWidth: Bool = true

    private var backgroundColor: Color {
        switch style {
        case .primary:
            return enabled ? .appTeal : .appTeal.opacity(0.45)
        case .secondary:
            return Color(.appLightYellow)
        }
    }
    
    private var foregroundColor: Color {
        switch style {
        case .primary:   return .white
        case .secondary: return .black
        }
    }
    
    private var shadowOpacity: Double {
        switch style {
        case .primary:   return enabled ? 0.08 : 0.0
        case .secondary: return 0.0
        }
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if iconPosition == .leading {
                    Image(systemName: iconName)
                        .font(.headline)
                }
                
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                if iconPosition == .trailing {
                    Image(systemName: iconName)
                        .font(.headline)
                }
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 24) // needed for non-full width
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(12)
        }
        .disabled(!enabled)
        .shadow(
            color: Color.black.opacity(shadowOpacity),
            radius: 8,
            x: 0,
            y: 6
        )
    }
}

#Preview{
    VStack(spacing: 22){
        LargeButton(title: "Back",
                    action: { print("Back tapped") },
                    style: .secondary,
                    iconPosition: .leading,
                    iconName: "arrow.left",
                    fullWidth: false)
        
        LargeButton(title: "Complete",
                    action: { print("Complete tapped") },
                    enabled: true,
                    style: .primary,
                    iconPosition: .trailing,
                    iconName: "arrow.right",
                    fullWidth: true
        ).padding()
        
    }
   
    
}

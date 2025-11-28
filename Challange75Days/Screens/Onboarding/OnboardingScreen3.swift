//
//  OnboardingScreen3.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 27/11/25.
//

import SwiftUI

struct OnboardingScreen3: View {
    
    @State var DOB: Date
    
    var body: some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(alignment: .leading, spacing: 22) {
                    
                    SplitProgressBar(totalSteps: 4, currentStep: 2)
                        .padding(.top,32)
                    
                    Text("When's your birthday?")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .padding(.horizontal)
                    
                    Text("Step 2 of 4")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal)
                    
                    DatePickerView(date: $DOB, label:"Date of Birth")
                        .padding()
                    
                    HStack(spacing: 16) {
                        LargeButton(
                            title: "Back",
                            action: { print("Back tapped") },
                            style: .secondary,
                            iconPosition: .leading,
                            iconName: "arrow.left",
                            fullWidth: false
                        )
                        
                        LargeButton(
                            title: "Complete",
                            action: { print("Complete tapped") },
                            enabled: true,
                            style: .primary,
                            iconPosition: .trailing,
                            iconName: "arrow.right",
                            fullWidth: true
                        )
                    }
                    .padding(.horizontal)
                    .padding(.bottom,22)
                }
                .background(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.06), radius: 18, x: 0, y: 8)
                )
                .padding(.horizontal, 22)
                .padding(.bottom, 44)
                .padding(.top, 6)
            }
        }
    }
    private func DoAction() {
        print("Name Added")
    }
}

#Preview {
    @Previewable @State var dob: Date = .now
    OnboardingScreen3(DOB: dob)
}

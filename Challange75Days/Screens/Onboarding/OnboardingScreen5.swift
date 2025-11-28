//
//  OnboardingScreen5.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct OnboardingScreen5: View {
    @State private var email:String = ""
    
    var body: some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(alignment: .leading, spacing: 22) {
                    
                    SplitProgressBar(totalSteps: 4, currentStep: 4)
                        .padding(.top,32)
                    
                    Text("What's your name?")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .padding(.horizontal)
                    
                    Text("Step 4 of 4")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal)
                    
                    Textfield(text: $email,
                              placeholder: "your.email@example.com",
                              keyboardType: .alphabet,
                              label: "Email Address")
                    .padding(.horizontal, 14)
                    .padding(.top, 6)
                    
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
                            enabled: !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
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
        print("Email Added")
    }
}

#Preview {
    OnboardingScreen5()
}

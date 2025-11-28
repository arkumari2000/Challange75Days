//
//  OnboardingScreen2.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 27/11/25.
//

import SwiftUI

struct OnboardingScreen2: View {
    @State private var name:String = ""
    
    var body: some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(alignment: .leading, spacing: 22) {
                    
                    SplitProgressBar(totalSteps: 4, currentStep: 1)
                        .padding(.top,32)
                    
                    Text("What's your name?")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .padding(.horizontal)
                    
                    Text("Step 1 of 4")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal)
                    
                    Textfield(text: $name,
                              placeholder: "Enter your Name",
                              keyboardType: .alphabet,
                              label: "Full Name")
                    .padding(.horizontal, 14)
                    .padding(.top, 6)
                    
                    LargeButton(title: "Continue", action: {
                        DoAction()
                    }, enabled: !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .padding(.horizontal, 14)
                    .padding(.bottom, 32)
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
    OnboardingScreen2()
}

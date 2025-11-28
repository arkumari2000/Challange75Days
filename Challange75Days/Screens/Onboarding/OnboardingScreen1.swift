//
//  OnboardingScreen1.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 25/11/25.
//

import SwiftUI

struct OnboardingScreen1: View {
    @State private var phoneNumber: String = ""
    
    var body: some View {
        
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(spacing: 22) {
                    
                    ZStack {
                        Circle()
                            .fill(.appTeal)
                            .frame(width: 96, height: 96)
                        Image(systemName: "iphone")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                            .foregroundColor(.white)
                    }
                    .padding(.top, 18)

                    Text("75 Day Challenge")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text("Enter your phone number to get started")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal, 28)
                    
                    Textfield(text: $phoneNumber,
                              placeholder: "+1 (555) 000-0000",
                              keyboardType: .phonePad,
                              label: "Phone Number")
                    .padding(.horizontal, 14)
                    .padding(.top, 6)

                    LargeButton(title: "Send OTP", action: {
                        DoAction()
                    }, enabled: !phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .padding(.horizontal, 14)
                    .padding(.bottom, 16)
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
        print("Send OTP to: \(phoneNumber)")
    }
    
}

#Preview {
    OnboardingScreen1()
}

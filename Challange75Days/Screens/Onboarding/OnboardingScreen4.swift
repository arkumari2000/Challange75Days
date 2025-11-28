//
//  OnboardingScreen4.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

enum UserGender: String, CaseIterable, Codable {
    case male = "Male"
    case female = "Female"
    case other = "Other"
    
    var displayTitle: String {
        rawValue.capitalized
    }
}

struct OnboardingScreen4: View {
    @State var SelectedGender: UserGender? = nil
    @State var isSelected: Bool
    
    var body: some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(alignment: .leading, spacing: 22) {
                    
                    SplitProgressBar(totalSteps: 4, currentStep: 3)
                        .padding(.top,32)
                    
                    Text("When's your gender?")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .padding(.horizontal)
                    
                    Text("Step 3 of 4")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal)
                    
                    
                    VStack(spacing: 12) {
                        ForEach(UserGender.allCases, id: \.rawValue) { gender in
                            Button(action: {
                                withAnimation {
                                    SelectedGender = gender
                                    isSelected = true
                                }
                            }) {
                                SelectableOptionCard(
                                    title: gender.displayTitle,
                                    subtitle: nil,
                                    isSelected: SelectedGender == gender,
                                    textColor: .black
                                )
                            }
                        }
                    }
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
                            enabled: isSelected,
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
    @Previewable @State var isSelected: Bool = false
    OnboardingScreen4(isSelected: false)
}

//
//  ProfileScreen.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct ProfileScreen: View {
    var body: some View {
        ScrollView{
            
            VStack(alignment: .leading, spacing: 20){
                HStack(spacing: 20){
                    Image(systemName: "person")
                        .resizable()
                        .frame(width:40, height: 40)
                        .foregroundStyle(.white)
                        .padding(20)
                        .background(
                            Circle()
                                .fill(.white.opacity(0.3))
                        )
                    VStack(alignment: .leading, spacing: 5){
                        Text("Krish Naik")
                            .font(.system(size: 30,weight: .semibold))
                            .foregroundStyle(.white)
                        
                        Text("Challenge Warrior")
                            .font(.system(size: 20))
                            .foregroundStyle(.white.opacity(0.8))
                        
                    }
                    
                    Spacer()
                }
                
                HStack(spacing:20){
                    StatusCard(number: 3, status: "Challenges")
                    StatusCard(number: 23, status: "Current Day")
                    StatusCard(number: 75, status: "best Rank")
                }
                .frame(height: 100)
                .padding(.top)
                
                PersonalInfoCard()
                
                ChallengeStatisticsCard()
                
                BadgeAndAchievementCard()
                
                Spacer()
                
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius:24)
                    .fill(Color(.appTeal))
                    .frame(height:400)
                    .offset(y:-800)
            )
        }
    }
}

#Preview {
    ProfileScreen()
}

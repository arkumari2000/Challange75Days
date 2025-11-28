//
//  ChallengeScreen.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct ChallengeScreen: View {
    var body: some View {
            ScrollView{
                ZStack(alignment: .top){
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color(.appTeal))
                        .ignoresSafeArea(.all)
                        .frame(height: 400)
                        .padding(.top,-80)
                    
                    VStack(alignment: .leading, spacing: 24){
                        HStack{
                            VStack(alignment: .leading, spacing: 10){
                                Text("Current Progress")
                                    .font(.title2)
                                    .foregroundColor(.appLightYellow.opacity(0.8))
                                Text("Day 23 of 75")
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.white)
                            }
                            Spacer()
                            
                            Image(systemName: "flame")
                                .resizable()
                                .foregroundStyle(.white)
                                .frame(width: 40,height: 47)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color(.orange))
                                        .frame(width:80,height:80)
                                        .padding()
                                        .shadow(radius: 5,
                                                x:0,
                                                y:6)
                                )
                                .padding()
                               
                            
                        }
                        ProgressBar(progress: 23,
                                    bgColor: .white.opacity(0.5),
                                    showPercentage: false
                        )
                        .padding(.top)
                        
                        HStack(spacing:20){
                            StatusCard(number: 22, status: "Completed")
                            StatusCard(number: 52, status: "Remaining")
                            StatusCard(number: 0, status: "Missed")
                        }
                        
                        Spacer()
                        
                        
                    }
                    .padding()
                    
                }
                Spacer()
            }
            
            
        
    }
}

#Preview {
    ChallengeScreen()
}

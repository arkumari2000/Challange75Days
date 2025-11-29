//
//  ChallengeScreen.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct ChallengeScreen: View {
    @State var taskList = [
        Task(taskName: "Atleast 30 mins of Workout",
             taskIcon: "dumbbell",
             isSelected: false,
             iconColor: .appTeal),
        Task(taskName: "Meditation",
             taskIcon: "brain",
             isSelected: false,
             iconColor: .appTeal),
        Task(taskName: "No Sugar",
             taskIcon: "birthday.cake",
             isSelected: false,
             iconColor: .orange),
        Task(taskName: "Read Something (10 Pages)",
             taskIcon: "book",
             isSelected: false,
             iconColor: .systemYellow),
        Task(taskName: "No Junk",
             taskIcon: "fork.knife",
             isSelected: false,
             iconColor: .red)
        
    ]
    
    
    private var completed: Int {
        taskList.filter { $0.isSelected }.count
    }
    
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
                    
                    ProgressBar(totalWidth: UIScreen.main.bounds.width-32, progress: 23, progressColor: .white, bgColor: .white.opacity(0.2), showPercentage: false
                    )
                    .padding(.top)
                    
                    HStack(spacing:20){
                        StatusCard(number: 22, status: "Completed")
                        StatusCard(number: 52, status: "Remaining")
                        StatusCard(number: 0, status: "Missed")
                    }
                    .frame(height: 100)
                    
                    TasksCard(tasks: $taskList, completed: completed)
                    
                    JourneyCard()
                    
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

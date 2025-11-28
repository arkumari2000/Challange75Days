//
//  tasksCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct tasksCard: View {
    @State var taskList = [
        tasks(taskName: "Atleast 30 mins of Workout",
              taskIcon: "dumbbell",
              isSelected: false,
              iconColor: .appTeal),
        tasks(taskName: "Meditation",
              taskIcon: "brain",
              isSelected: false,
              iconColor: .appTeal),
        tasks(taskName: "No Sugar",
              taskIcon: "birthday.cake",
              isSelected: false,
              iconColor: .orange),
        tasks(taskName: "Read Something (10 Pages)",
              taskIcon: "book",
              isSelected: false,
              iconColor: .systemYellow),
        tasks(taskName: "No Junk",
              taskIcon: "fork.knife",
              isSelected: false,
              iconColor: .red)
        
    ]
    var completed: Int = 0
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                VStack(alignment: .leading, spacing: 5){
                    Text("Today's Habits")
                        .foregroundStyle(.black)
                        .font(.system(size: 24, weight: .semibold))
                    Text("\(completed) of 5 completed")
                        .font(.system(size: 16))
                        .foregroundStyle(.gray)
                }
                Spacer()
                
                Image(systemName: "calendar")
                    .resizable()
                    .foregroundStyle(.appTeal)
                    .frame(width: 25, height: 25)
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.appTeal.opacity(0.2))
                    )
            }
            
            HStack(spacing: 10){
                ProgressBar(progress: 0, showPercentage: false)
                Text("\(completed)/5")
            }
            
            ForEach($taskList) { $task in
                CheckboxWithIconView(taskItem: $task)
                                }
            .padding(.vertical)
            
            
            Spacer()
        }
        .padding()
        
    }
}

#Preview {
    tasksCard()
}

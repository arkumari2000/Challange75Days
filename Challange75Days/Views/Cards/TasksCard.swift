//
//  tasksCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct TasksCard: View {
    @Binding var tasks: [Task]
    var completed: Int
    var body: some View {
        GeometryReader { geometry in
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
                    .padding(.vertical)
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
                    ProgressBar(totalWidth: geometry.size.width-80, progress: completed*20, progressColor: .appYellow, bgColor: Color(.lightGray).opacity(0.5), showPercentage: false)
                    Text("\(completed)/5")
                }
                .padding(.vertical)
                
                ForEach($tasks) { $task in
                    CheckboxWithIconView(taskItem: $task)
                }
                .padding(.top,10)
           
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(.white)
                    .shadow(radius: 5,
                            x:0,
                            y:6)
            )
            
        }
    }
}

#Preview {
    @State var taskList: [Task] = [Task(taskName: "Atleast 30 mins of Workout",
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
                                        iconColor: .red)]
    TasksCard(tasks: $taskList,completed: 2)
}

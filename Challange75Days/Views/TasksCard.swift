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
            GeometryReader { geometry in
                
                HStack(spacing: 10){
                    ProgressBar(totalWidth: geometry.size.width-50, progress: completed*20, progressColor: .appYellow, bgColor: Color(.lightGray).opacity(0.5), showPercentage: false)
                    Text("\(completed)/5")
                }
                .padding(.vertical)
            }
            ForEach($tasks) { $task in
                CheckboxWithIconView(taskItem: $task)
            }
            .padding(.top,10)
            
            
            Spacer()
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

#Preview {
    @State var taskList: [Task] = [Task(taskName: "At least 30 mins Workout", taskIcon: "dumbbell", isSelected: false, iconColor: .orange)]
    TasksCard(tasks: $taskList,completed: 2)
}

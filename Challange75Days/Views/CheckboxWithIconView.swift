//
//  CheckboxWithIconView.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct CheckboxWithIconView: View {
    @Binding var taskItem: Task
    
    var body: some View {
        HStack(spacing: 15){
            Image(systemName: taskItem.isSelected ? "checkmark.square.fill" : "square")
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(taskItem.isSelected ? .appTeal : .gray)
            
            Image(systemName: taskItem.taskIcon)
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(Color(taskItem.iconColor!))
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(taskItem.isSelected ? .white : .black.opacity(0.03))
                        .frame(width: 30,height: 30)
                )
                .frame(width:30, height: 30)
            
            Text(taskItem.taskName)
            
            Spacer()
        }
        .frame(maxWidth: .infinity) 
        
        .padding()
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.black.opacity(0.3), lineWidth: 1)
                .fill(taskItem.isSelected ? .appTeal.opacity(0.1) : .white.opacity(0.01))
        )
        .cornerRadius(16)
        .onTapGesture {
            taskItem.isSelected.toggle()
        }
    }
}

#Preview {
    @State var task1: Task = Task(taskName: "At least 30 mins Workout", taskIcon: "dumbbell", isSelected: false, iconColor: .orange)
    @State var task2: Task = Task(taskName: "At least 30 mins Workout", taskIcon: "dumbbell", isSelected: true, iconColor: .orange)

    CheckboxWithIconView(taskItem: $task1)
    CheckboxWithIconView(taskItem: $task2)
}

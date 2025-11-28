//
//  CheckboxWithIconView.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct CheckboxWithIconView: View {
    @Binding var taskItem: tasks
    
    var body: some View {
        HStack(spacing: 15){
            Image(systemName: taskItem.isSelected ? "checkmark.square.fill" : "square")
                .font(.system(size: 30, weight: .regular))
                .foregroundStyle(taskItem.isSelected ? .appTeal : .gray)
            
            Image(systemName: taskItem.taskIcon)
                .font(.system(size: 28, weight: .regular))
                .foregroundStyle(Color(taskItem.iconColor!))
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.black.opacity(0.03))
                        .frame(width: 45,height: 45)
                )
                .frame(width:30, height: 30)
            
            Text(taskItem.taskName)
            
            Spacer()
        }
        .frame(maxWidth: .infinity) 
        .onTapGesture {
            taskItem.isSelected.toggle()
        }
        .padding()
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.black.opacity(0.3), lineWidth: 1)
        )
        .cornerRadius(16)
        
        
    }
}

#Preview {
    @State var task: tasks = tasks(taskName: "At least 30 mins Workout", taskIcon: "dumbbell", isSelected: false, iconColor: .orange)
    CheckboxWithIconView(taskItem: $task)
}

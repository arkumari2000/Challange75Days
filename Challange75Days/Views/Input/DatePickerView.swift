//
//  DatePickerView.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 27/11/25.
//

import SwiftUI

struct DatePickerView: View {
    
    @Binding var date: Date
    var label:String? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // Title
            if let label = label{
                Text(label)
                    .font(.headline)
            }
            
            ZStack {
                
                DatePicker("",
                           selection: $date,
                           displayedComponents: .date
                )
                .datePickerStyle(.compact)
                .labelsHidden()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .opacity(0.02)
                
                HStack(spacing: 12) {
                    Image(systemName: "calendar")
                        .foregroundColor(.black)
                    
                    Text(formattedDate)
                        .foregroundColor(.black)
                        .fontWeight(.medium)
                    
                    Spacer()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.appYellow).opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(.appTeal), lineWidth: 1)
                )
                .cornerRadius(12)
                .allowsHitTesting(false)
                
            }
            .frame(height: 56)
        }
    }
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

#Preview {
    @Previewable @State var date: Date = .now
    DatePickerView(date: $date, label: "Select Your DOB")
        .padding()
}

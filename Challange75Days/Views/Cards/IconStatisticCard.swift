//
//  IconStatisticCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct IconStatisticCard: View {
    let title: String
    let subtitle: String?
    var icon: String
    let number: String
    var color: Color
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            
            Image(systemName: icon)
                .resizable()
                .frame(width: 25,height:25)
                .foregroundStyle(.white)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(color)
                        
                )
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text(title)
                    .foregroundColor( .primary)
                    .font(.system(size: 16, weight: .regular))
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .foregroundColor(.black.opacity(0.8))
                        .font(.system(size: 15))
                }
                
            }
            Spacer()
            
            Text(number)
                .foregroundColor(color)
                .font(.system(size: 20, weight: .bold))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.1))
                .stroke(color, lineWidth: 1)
        )
    }
}

#Preview {
    IconStatisticCard(title: "Total Challenges",
                      subtitle: "Completed and Ongoing",
                      icon: "flame",
                      number:"3",
                      color: .appTeal)
}

//
//  Badge.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct Badge: View {
    var title: String
    var description: String
    var icon: String
    var color: Color
    var earned: Bool
    
    var body: some View {
        
        VStack(alignment: .center, spacing: 10){
            Image(systemName: icon)
                .resizable()
                .frame(width: 30,height: 30)
                .foregroundStyle(earned ? color : .gray.opacity(0.8))
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(earned ? color.opacity(0.3) : .gray.opacity(0.3))
                )
            
            Text(title)
                .font(.system(size: 20,weight: .medium))
                .foregroundStyle(earned ? color : .gray.opacity(0.8))
            
            Text(description)
                .font(.system(size: 14,weight: .medium))
                .foregroundStyle(earned ? color.opacity(0.8) : .gray.opacity(0.8))
                .multilineTextAlignment(.center)
            
            if earned {
                Text("Earned")
                    .font(.system(size: 12,weight: .medium))
                    .foregroundStyle(.white)
                    .padding(5)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(color)
                    )
                
            }
                
        }
        .padding()
        .frame(maxWidth: 150,minHeight: 220)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(earned ? color.opacity(0.1) : .gray.opacity(0.1))
                .stroke(earned ? color : .gray.opacity(0.8), lineWidth:1)
                .frame(maxWidth: 150)
        )
        
    }
}

#Preview {
    Badge(title:"First Step",
          description: "Completed your first challenge",
          icon: "trophy",
          color: .orange,
          earned: false)
}

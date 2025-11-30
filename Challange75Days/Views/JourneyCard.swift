//
//  JourneyCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 29/11/25.
//

import SwiftUI

struct JourneyCard: View {
    let columns = [
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible())
        ]
    var body: some View {
        VStack(alignment: .leading){
            Text("75 Days Journey")
                .font(.title3)
            LazyVGrid(columns: columns) {
                            ForEach(1...75, id: \.self) {
//                                Color.orange.frame(width: 10, height: 10)
                                Text("\($0)")
                                    .foregroundStyle(.white)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                        .frame(width: 28, height: 28)
                                        .foregroundStyle(Color(($0)<25 ? .appTeal : ($0)==25 ? .appYellow : Color(.gray).opacity(0.3)))
                                    )
                                    .padding(.vertical,5)
                                
                            }
            }
            .padding(.vertical)
            
            Separator()
            
            HStack(spacing: 15){
                RoundedRectangle(cornerRadius: 8)
                .frame(width: 25, height: 25)
                .foregroundStyle(Color(.appTeal))
                
                Text("Completed")
                    .font(.subheadline)
                
                RoundedRectangle(cornerRadius: 8)
                .frame(width: 25, height: 25)
                .foregroundStyle(Color(.appYellow))
                
                Text("Today")
                    .font(.subheadline)
                
                RoundedRectangle(cornerRadius: 8)
                .frame(width: 25, height: 25)
                .foregroundStyle(Color(.gray).opacity(0.2))
                
                Text("Upcoming")
                    .font(.subheadline)
                
            }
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
    JourneyCard()
}

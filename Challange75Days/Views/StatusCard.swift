//
//  StatusCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct StatusCard: View {
    var number: Int
    var status: String
    
    var body: some View {
        ZStack(alignment: .center) {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(.white.opacity(0.2))
                .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 4)
                .frame(minWidth:100,minHeight: 100)
            
            VStack{
                Text("\(number)")
                    .foregroundStyle(.white)
                    .font(.system(size: 30, weight: .semibold))
                
                Text(status)
                    .foregroundStyle(.white.opacity(0.8))
                    
            }
        }
    }
}

#Preview {
    StatusCard(number: 3, status: "Availble")
}

//
//  BadgeAndAchievementCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct BadgeAndAchievementCard: View {
    let columns = [
            GridItem(.flexible()),
            GridItem(.flexible())
            ]
    
    
    var body: some View {
        VStack(alignment: .leading){
            Text("Badges and Achievements")
                .font(.system(size: 18,weight: .medium))
            
            LazyVGrid(columns: columns){
                Badge(title:"First Step",
                      description: "Completed your first challenge",
                      icon: "trophy",
                      color: .orange,
                      earned: true)
                Badge(title:"Perfectionist",
                      description: "Completed a challenge with no miss day",
                      icon: "target",
                      color: .appTeal,
                      earned: true)
                Badge(title:"Unstoppable",
                      description: "Completed 3+ challenges",
                      icon: "flame",
                      color: .red,
                      earned: true)
                Badge(title:"Champion",
                      description: "Completed 5 challenges",
                      icon: "medal",
                      color: .orange,
                      earned: false)
            }
            .padding(.top)
        }
        .padding(.vertical,30)
        .padding(.horizontal,20)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.white)
                .shadow(radius: 3, x:0, y:3)
        )
    }
}

#Preview {
    BadgeAndAchievementCard()
}

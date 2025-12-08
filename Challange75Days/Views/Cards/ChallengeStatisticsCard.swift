//
//  ChallengeStatisticsCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct ChallengeStatisticsCard: View {
    var body: some View {
        VStack(alignment: .leading,spacing: 15){
            Text("Challenge Statistics")
                .font(.system(size: 18,weight: .medium))
            
                IconStatisticCard(title: "Total Challenges",
                                  subtitle: "Completed and Ongoing",
                                  icon: "trophy",
                                  number:"3",
                                  color: .appTeal)
                .padding(.top)
                IconStatisticCard(title: "Longest Streak",
                                  subtitle: "Best performance",
                                  icon: "flame",
                                  number:"75",
                                  color: .orange)
                IconStatisticCard(title: "Total Days Completed",
                                  subtitle: "All challenges combined",
                                  icon: "target",
                                  number:"197 Days",
                                  color: .red)
            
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
    ChallengeStatisticsCard()
}

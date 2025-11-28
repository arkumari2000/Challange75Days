//
//  ProgressBar.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct ProgressBar: View {
    var progress: Int
    var progressColor: Color?
    var bgColor: Color?
    var showPercentage: Bool
    var body: some View {
        VStack(alignment: .leading){
            if showPercentage{
                HStack{
                    Text("Progress")
                        .foregroundStyle(.gray)
                    Spacer()
                    Text("\(progress)%")
                        .foregroundStyle(progressColor ?? .black)
                }
            }
            
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(bgColor ?? Color.appTeal)
                    .frame(height: 6)
                Capsule()
                    .fill(progressColor ?? .white)
                    .frame(width: UIScreen.main.bounds.width * CGFloat(Double(progress) * 0.01), height: 6)
            }
            .padding(.bottom, 5)
        }
        
    }
}

#Preview {
    ProgressBar(progress: 76, showPercentage: true)
}

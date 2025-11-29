//
//  ProgressBar.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct ProgressBar: View {
    var totalWidth: CGFloat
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
                    .fill(bgColor ?? Color.blue)
                    .frame(width: totalWidth, height: 6)
                Capsule()
                    .fill(progressColor ?? .white)
                    .frame(width: totalWidth * CGFloat(Double(progress) * 0.01), height: 6)
                    .animation(.easeInOut(duration: 0.25), value: progress)
            }
            .padding(.bottom, 5)
        }
        
    }
}

#Preview {
    ProgressBar(totalWidth:300,progress: 90, progressColor: .appTeal, bgColor: .black,showPercentage: true)
}

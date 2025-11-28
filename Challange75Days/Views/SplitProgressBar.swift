//
//  SplitProgressBar.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 27/11/25.
//

import SwiftUI

struct SplitProgressBar: View {
    var totalSteps: Int
    var currentStep: Int
    
    var body: some View {
        HStack(spacing: 12) {
                    ForEach(0..<totalSteps, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 10)
                            .fill(index <= currentStep-1 ? .appTeal : Color(.lightGray))
                            .frame(height: 10)
                    }
                }
                .padding(.horizontal, 20)
    }
}

#Preview {
    SplitProgressBar(totalSteps: 4, currentStep: 2)
}

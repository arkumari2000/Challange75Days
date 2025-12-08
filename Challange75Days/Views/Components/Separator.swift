//
//  Seprator.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 29/11/25.
//

import SwiftUI

import SwiftUI

struct Separator: View {
    
    var body: some View {
        Rectangle()
            .fill(Color.gray.opacity(0.2))
            .frame(height: 1)
            .padding(.horizontal, 24)
    }
}

#Preview {
    Separator()
}

//
//  LargeButton.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 26/11/25.
//

import SwiftUI

struct LargeButton: View {
    var title: String
    var action: () -> Void
    var enabled: Bool = true
    var showTrailingIcon: Bool = true
    
    var body: some View {
        Button(action: action) {
            HStack {
                Spacer()
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                if showTrailingIcon {
                    Image(systemName: "arrow.right")
                        .font(.headline)
                        .padding(.leading, 8)
                }
                Spacer()
            }
            .padding(.vertical, 14)
            .background(enabled ? .appTeal : .appTeal.opacity(0.45))
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .disabled(!enabled)
        .shadow(color: Color.black.opacity(enabled ? 0.08 : 0.0), radius: 8, x: 0, y: 6)
    }
}

#Preview {
    
}

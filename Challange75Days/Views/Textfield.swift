//
//  TextField.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 26/11/25.
//

import SwiftUI

struct Textfield: View {
    @Binding var text: String
        var placeholder: String
        var keyboardType: UIKeyboardType = .default
        var label: String? = nil
        
        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                if let label = label {
                    Text(label)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
                
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color(.secondarySystemBackground))
                        .frame(height: 54)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(.systemGray5), lineWidth: 1)
                        )

                    if text.isEmpty {
                        Text(placeholder)
                            .foregroundColor(Color(.placeholderText))
                            .padding(.leading, 16)
                    }
                    
                    TextField("", text: $text)
                        .keyboardType(keyboardType)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.never)
                        .padding(.leading, 16)
                        .frame(height: 54)
                }
            }
        }
}

#Preview {
    @State var text:String = ""
    Textfield(text: $text, placeholder: "Hey")
}

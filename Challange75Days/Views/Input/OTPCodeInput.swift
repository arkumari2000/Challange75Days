//
//  OTPCodeInput.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 27/11/25.
//

import SwiftUI

struct OTPCodeInput: View {
    @Binding var code: String
    let length: Int
    var autoFocus: Bool = true
    
    @FocusState private var isFocused: Bool
    
    init(code: Binding<String>, length: Int = 6, autoFocus: Bool = true) {
        self._code = code
        self.length = length
        self.autoFocus = autoFocus
    }
    
    var body: some View {
        ZStack {
            HStack(spacing: 10) {
                ForEach(0..<length, id: \.self) { index in
                    let char = character(at: index)
                    Text(char.map(String.init) ?? "\u{200B}")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.appTeal)
                        .frame(width: 52, height: 56)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                        )
                        .cornerRadius(12)
                }
            }
            .contentShape(Rectangle())
            .padding(.horizontal)
            .onTapGesture { isFocused = true }
            
            // Hidden textfield to capture input
            TextField("", text: Binding(
                get: { code },
                set: { newValue in
                    let filtered = newValue.filter { $0.isNumber }
                    code = String(filtered.prefix(length))
                }
            ))
            .keyboardType(.numberPad)
            .textContentType(.oneTimeCode)
            .foregroundColor(.clear)
            .accentColor(.clear)
            .tint(.clear)
            .frame(width: 0.1, height: 0.1)
            .opacity(0.02)
            .focused($isFocused)
        }
        .task {
            if autoFocus { isFocused = true }
        }
    }
    
    private func character(at index: Int) -> Character? {
        guard index < code.count else { return nil }
        let stringIndex = code.index(code.startIndex, offsetBy: index)
        return code[stringIndex]
    }
}

#Preview {
    @Previewable @State var code = "123"
    return OTPCodeInput(code: $code)
        .padding()
        .background(Color.gray.opacity(0.2))
}

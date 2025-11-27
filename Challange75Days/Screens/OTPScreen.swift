//
//  OTPScreen.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 26/11/25.
//

import SwiftUI

struct OTPScreen: View {
    
    @State private var code:String = ""
    
    var body: some View {
        
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            
            VStack {
                
                VStack(spacing: 22) {
                    
                    ZStack {
                        Circle()
                            .fill(.appTeal)
                            .frame(width: 96, height: 96)
                        Image(systemName: "iphone")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                            .foregroundColor(.white)
                    }
                    .padding(.top, 18)

                    Text("75 Day Challenge")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text("Enter the OTP sent to your phone")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.horizontal, 28)
                    
                    OTPCodeInput(code: $code,autoFocus: false)
                                            
                    Link("Resend OTP", destination: URL(string :"www.resendotp.in")!)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.orange)
                    
                    LargeButton(title: "Verify & Comtinue", action: {
                        DoAction()
                    }, enabled: !code.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .padding(.horizontal, 14)
                    .padding(.bottom, 16)
                    
                    Text("Change Phone Number")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(.systemGray))
                        .padding(.bottom,28)
                    
                    
                }
                .background(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.06), radius: 18, x: 0, y: 8)
                )
                .padding(.horizontal, 22)
                .padding(.bottom, 20)
                .padding(.top, 6)
            }
        }
    }
    private func DoAction() {
        print("Move to next screen")
    }
    

}

#Preview {
    OTPScreen()
}

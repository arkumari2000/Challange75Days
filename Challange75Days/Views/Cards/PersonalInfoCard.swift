//
//  PersonalInfoCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct PersonalInfoCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10){
            HStack{
                Text("Personal Information")
                    .font(.system(size: 18,weight: .medium))
                
                Spacer()
                
                Image(systemName: "pencil")
                    .resizable()
                    .frame(width: 20,height: 20)
                    
                
                Text("Edit")
                    .font(.system(size: 18))
            }
            
            HStack{
                Image(systemName: "person")
                
                Text("Name")
            }
            .padding(.top,20)
            
            Text("Krish Naik")
                .font(.system(size: 18,weight: .medium))
            
            HStack{
                Image(systemName: "envelope")
                
                Text("Email")
            }
            .padding(.top,10)
            
            Text(verbatim: "KrishNaik@example.com")
                .font(.system(size: 18,weight: .medium))
            
            HStack{
                Image(systemName: "phone")
                
                Text("Phone Number")
            }
            .padding(.top,10)
            
            Text("+1 (555) 123-45767 (Non-editable)")
                .font(.system(size: 18,weight: .medium))
                .foregroundStyle(.gray)
            
            HStack{
                Image(systemName: "calendar")
                
                Text("Date of Birth")
                    
            }
            .padding(.top,10)
            Text("May 15, 1990")
                .font(.system(size: 18,weight: .medium))
            
            HStack{
                Image(systemName: "figure")
                
                Text("Gender")
            }
            .padding(.top,10)
            
            Text("Male")
                .font(.system(size: 18,weight: .medium))
            
            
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
    PersonalInfoCard()
}

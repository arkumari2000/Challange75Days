//
//  TabView.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        
        TabView() {
            ChallengeScreen()
                .tabItem{
                    Image(systemName: "house")
                    Text("Challenge")
                }
                .tag("Home")
            BlogScreen()
                .tabItem{
                    Image(systemName: "book")
                    Text("Blog")
                }
                .tag("Education")
            ProfileScreen()
                .tabItem{
                    Image(systemName: "person")
                    Text("Profile")
                }
                .tag("Profile")
            
        }.accentColor(.appTeal)
    }
}

#Preview {
    MainTabView()
}

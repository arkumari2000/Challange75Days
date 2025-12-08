//
//  BlogCard.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 06/12/25.
//

import SwiftUI

struct BlogCard: View {
    var blog: Blog
    
    var body: some View {
        VStack(spacing: 20){
            ZStack(alignment: .topLeading){
                Image(systemName: blog.blogImage)
                    .resizable()
                    .frame(width: .infinity, height: 200)
                
                Text(blog.blogCategory)
                    .foregroundStyle(.appTeal)
                    .padding(5)
                    .background(
                        Capsule()
                            .fill(.white)
                    )
                    .padding()
            }
            VStack(alignment: .leading,spacing: 15){
                Text(blog.blogTitle)
                    .font(.title3)
                Text(blog.blogDescription)
                    .font(.subheadline)
                
                HStack{
                    Image(systemName: "clock")
                        .foregroundStyle(.gray)
                    
                    Text(blog.blogReadTime)
                        .foregroundStyle(.gray)
                    
                    Spacer()
                    
                    Image(systemName: "arrow.right")
                        .foregroundStyle(.appYellow)
                }
            }
            .padding()
            
            
        }.background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.white)
                .shadow(radius: 3,
                        x:0,
                        y:3)
        )
    }
}

#Preview {
    var blog: Blog = Blog(
        blogImage: "leaf.fill",
        blogTitle: "10 Simple Nutrition Habits for a Healthier Life",
        blogDescription: "Learn easy, science-backed nutrition habits you can adopt today to boost energy, improve digestion, and stay healthier in the long run.",
        blogCategory: "Nutrition",
        blogReadTime: "5 min read",
        blogContent: """
Building healthy nutrition habits doesn’t need to be complicated. In this blog, we break down 10 simple changes you can adopt today...
"""
    )
    BlogCard(blog: blog)
        .padding()
}

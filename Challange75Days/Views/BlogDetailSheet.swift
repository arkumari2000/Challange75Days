//
//  BlogDetailSheet.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 26/12/25.
//

import SwiftUI

struct BlogDetailSheet: View {
    
    let blog: Blog
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
               
                Image(systemName: blog.blogImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                    .foregroundStyle(.appTeal)
                    .frame(maxWidth: .infinity)
                    .padding(.top)
                
                Text(blog.blogTitle)
                    .font(.title2)
                    .bold()
               
                HStack {
                    Text(blog.blogCategory)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.appTeal.opacity(0.15))
                        .clipShape(Capsule())
                    
                    Text(blog.blogReadTime)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Divider()

                Text(blog.blogContent)
                    .font(.body)
                    .foregroundColor(.primary)
                
            }
            .padding()
        }
    }
}

#Preview {
    let blog: Blog = Blog(blogImage: "leaf.fill",
                          blogTitle: "10 Simple Nutrition Habits for a Healthier Life",
                          blogDescription: "Discover small, impactful nutrition habits to boost your energy and overall well-being.",
                          blogCategory: "Nutrition",
                          blogReadTime: "5 min read",
                          blogContent: """
                  Healthy eating doesn't require extreme diets. Here are 10 simple habits you can adopt today to improve digestion, increase energy, and support long-term health...
                  """)
    BlogDetailSheet(blog: blog)
}

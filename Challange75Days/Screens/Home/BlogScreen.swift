//
//  BlogScreen.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import SwiftUI

struct BlogScreen: View {
    var categories: [String] = ["All","Nutrition", "Science", "Mindfulness", "Personal Growth", "Fitness"]
    
    let blogs: [Blog] = [
        Blog(
            blogImage: "leaf.fill",
            blogTitle: "10 Simple Nutrition Habits for a Healthier Life",
            blogDescription: "Discover small, impactful nutrition habits to boost your energy and overall well-being.",
            blogCategory: "Nutrition",
            blogReadTime: "5 min read",
            blogContent: """
    Healthy eating doesn't require extreme diets. Here are 10 simple habits you can adopt today to improve digestion, increase energy, and support long-term health...
    """
        ),
        
        Blog(
            blogImage: "brain.head.profile",
            blogTitle: "The Science Behind Mindfulness: What Actually Changes?",
            blogDescription: "Understand the neurological impacts of mindfulness and why it reduces stress effectively.",
            blogCategory: "Mindfulness",
            blogReadTime: "7 min read",
            blogContent: """
    Mindfulness changes how your brain processes stress. Studies show increased activity in the prefrontal cortex and reduced amygdala reactivity...
    """
        ),
        
        Blog(
            blogImage: "figure.walk",
            blogTitle: "A Beginner-Friendly Home Workout Routine",
            blogDescription: "No equipment needed — start building strength and stamina with this structured plan.",
            blogCategory: "Fitness",
            blogReadTime: "6 min read",
            blogContent: """
    Home workouts are accessible and flexible. This routine focuses on functional movements, making it perfect for beginners...
    """
        ),
        
        Blog(
            blogImage: "sparkles",
            blogTitle: "How to Create a Personal Growth Roadmap for 2025",
            blogDescription: "Learn how to set goals that stick and create systems to achieve real personal transformation.",
            blogCategory: "Personal Growth",
            blogReadTime: "4 min read",
            blogContent: """
    A personal growth roadmap helps you clarify your vision. Start by reflecting on your values, strengths, and areas for development...
    """
        ),
        
        Blog(
            blogImage: "book.closed.fill",
            blogTitle: "Boost Your Brain Health With These Daily Habits",
            blogDescription: "Daily lifestyle choices that enhance cognitive function and long-term brain health.",
            blogCategory: "Science",
            blogReadTime: "5 min read",
            blogContent: """
    Your brain thrives with the right habits. From high-quality sleep to mental stimulation, these daily practices improve focus and memory...
    """
        )
    ]

    @State private var selectedBlog: Blog?
    @State private var showBlogSheet = false
    
    let columns = [GridItem(.adaptive(minimum: 110), spacing: 8)]
    var body: some View {
        ScrollView{
            
            ZStack(alignment: .topLeading){
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(.appTeal))
                    .ignoresSafeArea(.all)
                    .frame(height: 200)
                    .padding(.top,-80)
                
                VStack(alignment: .leading, spacing: 10){
                    Text("Inspiration & Tips")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                    Text("Read Articles to stay motivated on your Journey")
                        .foregroundColor(.appLightYellow.opacity(0.8))
                    
                    Text("Categories")
                        .font(.system(size: 20, weight: .bold))
                        .padding(.top,50)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack{
                            ForEach(categories, id: \.self){category in
                                Text("\(category)")
                                    .padding(8)
                                    .background(
                                        Capsule()
                                            .stroke(Color.gray, lineWidth: 1)
                                        
                                    )
                            }
                        }
                        .padding(2)
                    }
                    
                    ForEach(blogs){ blog in
                        BlogCard(blog: blog)
                            .padding(.vertical)
                            .onTapGesture {
                                selectedBlog = blog
                                showBlogSheet = true
                            }
                    }
                    
                }
                .padding()
            }
        }
        .sheet(isPresented: $showBlogSheet) {
            if let blog = selectedBlog {
                BlogDetailSheet(blog: blog)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

#Preview {
    var categories: [String] = ["All","Nutrition", "Science", "Mindfulness", "Personal Growth", "Fitness"]
    BlogScreen(categories: categories)
}

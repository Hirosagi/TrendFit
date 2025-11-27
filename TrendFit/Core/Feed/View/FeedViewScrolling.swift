//
//  FeedViewScrolling.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 14/08/2024.
//


import SwiftUI

struct FeedViewScrolling: View {
    @ObservedObject var viewModel = FeedViewModelScrolling()
    
    var body: some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(viewModel.posts) { post in
                    FeedCell(post: post)
                        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .ignoresSafeArea()
        .onAppear {
            Task {
                do {
                    try await viewModel.fetchPosts()
                } catch {
                    print("Failed to fetch posts: \(error)")
                }
            }
        }
    }
}

#Preview {
   FeedViewScrolling()
}

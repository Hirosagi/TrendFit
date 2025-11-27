//
//  FeedCellViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/09/2023.
//

import Foundation

@MainActor
class FeedCellViewModel: ObservableObject{
    @Published var post: Post
    
    init(post: Post){
        self.post = post
        Task{
            try await checkIfUserLikedPost()
            try await checkIfUserFavoritePost()
            fetchLikeFavoriteNumber()
        }
    }
    
    func like() async throws{
        do {
            let postCopy = post
            post.didLike = true
            post.likeFavorite?.like += 1
            try await PostService.likePost(postCopy)
            print("okokoko")
        }catch{
            post.didLike = false
            post.likeFavorite?.like -= 1
        }
    }
    
    func unlike() async throws{
        do {
            let postCopy = post
            post.didLike = false
            post.likeFavorite?.like -= 1
            try await PostService.unlikePost(postCopy)
        }catch{
            post.didLike = false
            post.likeFavorite?.like += 1
        }
    }
    func checkIfUserLikedPost() async throws{
        self.post.didLike = try await PostService.checkIfUserLikedPost(post)
    }
    
    func favorite() async throws{
        
        do {
            let postCopy = post
            post.didFavorite = true
            post.likeFavorite?.favorite += 1
            try await PostService.favoritePost(postCopy)
        }catch{
            post.didFavorite = false
            post.likeFavorite?.favorite -= 1
        }
    }
    
    func unFavorite()async throws{
        
        do {
            let postCopy = post
            post.didFavorite = false
            post.likeFavorite?.favorite -= 1
            try await PostService.unFavoritePost(postCopy)
        }catch{
            post.didFavorite = true
            post.likeFavorite?.favorite += 1
        }
        
    }
    
    func checkIfUserFavoritePost() async throws{
        self.post.didFavorite = try await PostService.checkIfUserFavoritePost(post)
    }
    
    func fetchLikeFavoriteNumber(){
        Task{
            self.post.likeFavorite = try await PostService.fetchLikeFavoriteNumber(uid: post.id)
        }
    }
    
}

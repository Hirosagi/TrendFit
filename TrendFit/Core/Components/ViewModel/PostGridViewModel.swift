//
//  PostGridViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 31/08/2023.
//

import Foundation
import Firebase

@MainActor
class PostGridViewModel: ObservableObject{
    private let user: User
    @Published var posts = [Post]()
    @Published var FavoritePost = [Post]()
    
    init(user: User){
        self.user = user
        
        Task {try await fetchUserPosts()
            try await fetchFavoriteUsers(forUid: user.id)
        }
    }
    
    @MainActor
    func fetchUserPosts() async throws{
        self.posts = try await PostService.fetchUserPosts(uid: user.id)
        
        for i in 0 ..< posts.count{
            posts[i].user = self.user
        }
    }
    
    private func fetchFavoriteUsers(forUid uid: String) async throws {
        guard let snapshot = try? await firebaseConstants.UsersCollection.document(uid).collection("user-favorites").getDocuments() else { return }
        
        try await fetchPosts(snapshot)
    }
    
    private func fetchPosts(_ snapshot: QuerySnapshot?) async throws {
        guard let documents = snapshot?.documents else { return }
        
        for doc in documents {
            let posts = try await PostService.fetchPost(withId: doc.documentID)
            FavoritePost.append(posts)
        }
    }
}

//
//  WhoLikeViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 29/10/2023.
//

import Foundation
import Firebase

class WhoLikeViewModel: ObservableObject{
    @Published var post: Post
    @Published var users = [User]()
    
    init(post: Post){
        self.post = post
        Task{
            try await fetchUserLike(forUid: post.id)
        }
    }
    
    private func fetchUserLike(forUid uid: String) async throws {
        guard let snapshot = try? await firebaseConstants.PostCollection.document(uid).collection("post-likes").getDocuments() else { return }
        try await fetchUsers(snapshot)
    }
    
    private func fetchUsers(_ snapshot: QuerySnapshot?) async throws {
        guard let documents = snapshot?.documents else { return }
        
        for doc in documents {
            let user = try await UserService.fetchUser(withUid: doc.documentID)
            users.append(user)
        }
    }
    
    func filteredUsers(_ query: String ) -> [User]{
        let lowercasedQuery = query.lowercased()
        return users.filter({$0.username.lowercased().contains(lowercasedQuery) ||
            $0.fullname.lowercased().contains(lowercasedQuery)})
    }
}

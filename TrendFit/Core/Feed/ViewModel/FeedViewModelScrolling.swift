//
//  FeedViewModelScrolling.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 14/08/2024.
//

import Foundation
import Firebase
import SwiftUI

@MainActor
class FeedViewModelScrolling: ObservableObject {
    @Published var posts = [Post]()
    
    init(){
        Task {fetchPosts}
    }
    
    func fetchPosts() async throws{
        let snapshot = try await Firestore.firestore().collection("post").getDocuments()
        self.posts = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
        
        self.posts = posts.sorted(by: { $0.timestamp.dateValue() > $1.timestamp.dateValue() })
        
        for i in 0 ..< posts.count{
            for post in posts {
                let ownerUid = post.ownerUid
                let postUser = try await UserService.fetchUser(withUid: ownerUid)
                posts[i].user = postUser
        }
        
        }
    }
    
    
}

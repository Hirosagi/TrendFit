//
//  keep.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 14/08/2024.
//

import Foundation
import Firebase

class FeedModel: ObservableObject {
    @Published var posts = [Post]()
    
    init(){
        Task {fetchPosts}
    }
    
    func fetchPosts() async throws{
        let snapshot = try await Firestore.firestore().collection("post").getDocuments()
        self.posts = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
    }
}

//
//  CommentService.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import FirebaseFirestoreSwift
import Firebase

struct commentService{
    
    let postId: String
    
    func uploadComment(_ comment: Comment) async throws {
        guard let commentData = try? Firestore.Encoder().encode(comment) else {return}
        
        try await firebaseConstants.PostCollection
            .document(postId)
            .collection("post-comments")
            .addDocument(data: commentData)
    }
    
    func fetchComments() async throws -> [Comment]{
        let snapshot = try await firebaseConstants.PostCollection
            .document(postId)
            .collection("post-comments")
            .order(by: "timestamp", descending: true)
            .getDocuments()
        
        return snapshot.documents.compactMap({try? $0.data(as: Comment.self)})
    }
}

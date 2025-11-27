//
//  Comment.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/09/2023.
//

import Firebase
import FirebaseFirestoreSwift

struct Comment: Identifiable, Codable{
    @DocumentID var commentId: String?
    let postOwnerUid: String
    let commentText: String
    let PostId: String
    let timestamp: Timestamp
    let commentOwnerUid: String
    let profileImageUrl: String?
    let username: String
    
    var user: User?
    
    var id: String{
        return commentId ?? NSUUID().uuidString
    }
}

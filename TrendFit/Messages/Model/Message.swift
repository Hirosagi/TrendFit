//
//  Message.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import FirebaseFirestoreSwift
import Firebase

struct Message: Identifiable, Decodable{
    @DocumentID var id: String?
    let fromId: String
    let toId: String
    let read: Bool
    let text: String
    let timestamp: Timestamp
    let isMessage: Bool
    let post: Post?
    
    var user: User?
    
    var isFromCurrentUser: Bool {
        return fromId == Auth.auth().currentUser?.uid
    }
}

enum MessageType{
    case message
    case post

    
    var dimension: Bool{
        switch self {
        case .message:
            return true
        case .post:
            return false

        }
    }
}


//
//  Notifcation.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/11/2023.
//

import FirebaseFirestoreSwift
import Firebase


struct Notification: Identifiable, Decodable{
    @DocumentID var id: String?
    var postID: String?
    let username: String
    let profileImageUrl: String?
    let report: String?
    let timestamp: Timestamp
    let type: NotificationType
    let uid: String
    
    var isFollowed: Bool? = false
    var post: Post?
    var user: User?
}

enum NotificationType: Int, Decodable{
    case like
    case comment
    case follow
    case signaler
    
    var notificationMessage: String{
        switch self{
        case .like: return " liked one of your posts."
        case .comment: return " commented one of your posts"
        case .follow: return " started following you"
        case .signaler: return " signalement de machin pour jsp"
        }
    }
}


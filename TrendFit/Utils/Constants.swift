//
//  Constants.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import Firebase

struct firebaseConstants{
    static let Root = Firestore.firestore()
    
    static let UsersCollection = Root.collection("user")
    
    static let PostCollection = Root.collection("post")
    
    static let FollowingCollection = Root.collection("following")
    
    static let FollowersCollection = Root.collection("followers")
    
    static let NotificationsCollection = Root.collection("notifications")
    
    static let MessagesCollection = Root.collection("messages")
}

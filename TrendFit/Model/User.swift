//
//  User.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import Foundation
import Firebase

struct User: Identifiable, Hashable, Codable{
    let id: String
    var username: String
    var profilImageUrl: String?
    var fullname: String
    var bio: String?
    let email: String
  
    var isFollowed: Bool? = false
    var isCertify: Bool? = false
    var stats: UserStats?
    var count: PostCount?
    var countF: PostCountFollowing?
    
    var iscurrentUser: Bool{
        guard let currentUid = Auth.auth().currentUser?.uid else {return false}
        return currentUid == id
    }
}

struct PostCount: Codable, Hashable{
    var postCount: Int
}

struct PostCountFollowing: Codable, Hashable{
    var postCount: Int
}

struct UserStats: Codable, Hashable{
    var followingCount: Int
    var followersCount: Int
    var postsCount: Int
}

struct FollowUser: Identifiable, Hashable, Codable{
    let id: String
    var username: String
    var profilImageUrl: String?
    var fullname: String
}
extension User{
    static var MOCK_USERS: [User] = [
        .init(id: NSUUID().uuidString, username: "Batman", profilImageUrl: nil, fullname: "Bruce Wayne", bio: "I love pizza, burger et hot-dog", email: "Batman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "EmmaMangle", profilImageUrl: nil, fullname: "Emma", bio: "I love Marion my girl", email: "Emma@gmail.com"),
        .init(id: NSUUID().uuidString, username: "SylvainSen", profilImageUrl: nil, fullname: "Syvain", bio: "Marion is the best", email: "Sylvain@gmail.com"),
        .init(id: NSUUID().uuidString, username: "chris.emd", profilImageUrl: nil, fullname: "Chris", bio: "cheeeeeeeeeeeeeee", email: "Chris@gmail.com"),
        .init(id: NSUUID().uuidString, username: "Soleneny", profilImageUrl: nil, fullname: "Solene", bio: "I love me-bibz", email: "Solene@gmail.com"),
    ]
}

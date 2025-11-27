//
//  PostService.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 31/08/2023.
//

import Foundation
import Firebase

struct PostService{
    
    private static let postsCollection = firebaseConstants.PostCollection
    
    static func fetchFeedPost() async throws -> [Post]{
        let snapshot = try await postsCollection.order(by: "timestamp", descending: true).getDocuments()
        var posts = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
        
        for i in 0 ..< posts.count{
            let post = posts[i]
            let ownerUid = post.ownerUid
            let postUser = try await UserService.fetchUser(withUid: ownerUid)
            posts[i].user = postUser
        }
        return posts
    }
    
    
    static func fetchPost(withId id: String) async throws -> Post {
        let postSnapshot = try await firebaseConstants.PostCollection.document(id).getDocument()
        let post = try postSnapshot.data(as: Post.self)
        return post
    }
    
    static func fetchUserPosts(uid: String) async throws -> [Post]{
        let snapshot = try await postsCollection.whereField("ownerUid", isEqualTo: uid).getDocuments()
        let pots = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
        return pots.sorted(by: {$0.timestamp.dateValue() > $1.timestamp.dateValue()})
    }
    
    static func UserMessagePost(ImageUrl: String) async throws -> [Post] {
        let snapshot = try await postsCollection.whereField("ownerUid", isEqualTo: ImageUrl).getDocuments()
        let pots = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
        return pots.sorted(by: {$0.timestamp.dateValue() > $1.timestamp.dateValue()})
    }
    
    static func fetchUserFavoritePost(uid: String) async throws -> [Post]{
        let snapshot = try await  firebaseConstants.UsersCollection.document(uid).collection("user-favorites").getDocuments()
        let pots = try snapshot.documents.compactMap({ try $0.data(as: Post.self)})
        return pots.sorted(by: {$0.timestamp.dateValue() > $1.timestamp.dateValue()})
    }
    
    
    
    static func deletePost(post: Post) async throws{
        
        let snapshot = try await firebaseConstants.PostCollection.document(post.id).collection("post-favorites").getDocuments()
        
        for document in snapshot.documents {
            try await firebaseConstants.UsersCollection
                .document(document.documentID)
                .collection("user-favorites")
                .document(post.id)
                .delete()
        }
        
        let snapshot2 = try await firebaseConstants.FollowersCollection.document(post.ownerUid).collection("user-followers").getDocuments()
        
        for document in snapshot2.documents {
            try await firebaseConstants.UsersCollection
                .document(document.documentID)
                .collection("user-feed")
                .document(post.id)
                .delete()
        }
        let _ = try await firebaseConstants.UsersCollection.document(post.ownerUid).collection("user-feed").document(post.id).delete()
        
         let _ =  try await firebaseConstants
            .PostCollection
            .document(post.id)
            .delete()
    }
}

extension PostService{
    static func likePost(_ post: Post) async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        async let _ = try await postsCollection.document(post.id).collection("post-likes").document(uid).setData([:])
        async let _ = try await firebaseConstants.UsersCollection.document(uid).collection("user-likes").document(post.id).setData([:])
        
        NotificationViewModel.uploadNotification(toUid: post.ownerUid, type: .like, post: post)
    }
    
    static func unlikePost(_ post: Post) async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        async let _ = try await postsCollection.document(post.id).collection("post-likes").document(uid).delete()
        async let _ = try await firebaseConstants.UsersCollection.document(uid).collection("user-likes").document(post.id).delete()
        
        try await NotificationViewModel.deleteNotification(toUid: post.ownerUid, type: .like)
    }
    static func checkIfUserLikedPost(_ post: Post) async throws -> Bool{
        guard let uid = Auth.auth().currentUser?.uid else {return false}
        
        let snapshot = try await firebaseConstants.UsersCollection.document(uid).collection("user-likes").document(post.id).getDocument()
        return snapshot.exists
    }
}

extension PostService{
    static func favoritePost(_ post: Post) async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        async let _ = try await postsCollection.document(post.id).collection("post-favorites").document(uid).setData([:])
        async let _ = try await firebaseConstants.UsersCollection.document(uid).collection("user-favorites").document(post.id).setData([:])
        
    }
    
    static func unFavoritePost(_ post: Post) async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        async let _ = try await postsCollection.document(post.id).collection("post-favorites").document(uid).delete()
        async let _ = try await firebaseConstants.UsersCollection.document(uid).collection("user-favorites").document(post.id).delete()
        
    }
    
    static func checkIfUserFavoritePost(_ post: Post) async throws -> Bool{
        
        guard let uid = Auth.auth().currentUser?.uid else {return false }
        
        let snapshot = try await firebaseConstants.UsersCollection.document(uid).collection("user-favorites").document(post.id).getDocument()
        return snapshot.exists
    }
}

extension PostService {
     static func updateUserFeedsAfterPost(postId: String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let followersSnapshot = try await firebaseConstants.FollowersCollection.document(uid).collection("user-followers").getDocuments()
        
        for document in followersSnapshot.documents {
            try await firebaseConstants
                .UsersCollection
                .document(document.documentID)
                .collection("user-feed")
                .document(postId).setData([:])
        }
        
        try await firebaseConstants.UsersCollection.document(uid).collection("user-feed").document(postId).setData([:])
    }
}

extension PostService{
    static func fetchTotal () async throws -> postTotal{
        async let totalSnapshot = try await postsCollection.getDocuments()
        let totalCount = try await totalSnapshot.count
        
        return .init(postTotal: totalCount)
    }
    
    static func fetchLikeFavoriteNumber(uid: String) async throws -> likeFavoriteNumber{
        async let likeSnapshot = try await firebaseConstants
            .PostCollection
            .document(uid)
            .collection("post-likes")
            .getDocuments()
        let likeCount = try await likeSnapshot.count
        
        async let favoriteSnapshot = try await firebaseConstants
            .PostCollection
            .document(uid)
            .collection("post-favorites")
            .getDocuments()
        let favoiteCount = try await favoriteSnapshot.count
        
        return .init(like: likeCount, favorite: favoiteCount )
    }
}

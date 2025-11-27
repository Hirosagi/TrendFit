//
//  UserService.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import Firebase
import FirebaseAuth

class UserService{
    
    @Published var currentUser: User?
    
    static let shared = UserService()
    
    @Published var userSession: FirebaseAuth.User?
    
    @MainActor
    func fetchCurrentUser() async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        self.currentUser = try await firebaseConstants.UsersCollection
            .document(uid).getDocument(as: User.self)
    }
    
    
    
    static func fetchUser(withUid uid: String) async throws -> User {
        let snapshot = try await firebaseConstants.UsersCollection.document(uid).getDocument()
        let user = try snapshot.data(as: User.self)
        return user
    }
    
    static func fetchAllUsers() async throws -> [User]{
        let snapshot = try await firebaseConstants.UsersCollection.getDocuments()
        return snapshot.documents.compactMap({ try? $0.data(as: User.self)})
    }
    
}

extension UserService{
    static func follow(uid: String, fullname: String, username: String, profileImageUrl: String){
        guard  let currentUid = Auth.auth().currentUser?.uid else {return}
        
        let data: [String: Any] = ["fullname": fullname,
                                   "username": username,
                                   "id": uid,
                                   "profileImageUrl": profileImageUrl]
        
        let data2: [String: Any] = ["fullname": "",
                                    "username": "",
                                    "id": currentUid,
                                    "profileImageUrl": ""]
        
            firebaseConstants
            .FollowingCollection
            .document(currentUid)
            .collection("user-following")
            .document(uid)
            .setData(data)
        
            firebaseConstants
            .FollowersCollection
            .document(uid)
            .collection("user-followers")
            .document(currentUid)
            .setData(data2)
        
        NotificationViewModel.uploadNotification(toUid: uid, type: .follow)
    }
    
    static func unfollow(uid: String){
        guard  let currentUid = Auth.auth().currentUser?.uid else {return}
        firebaseConstants
            .FollowingCollection
            .document(currentUid)
            .collection("user-following")
            .document(uid)
            .delete()
        
        firebaseConstants
            .FollowersCollection
            .document(uid)
            .collection("user-followers")
            .document(currentUid)
            .delete()
        Task{
            try await NotificationViewModel.deleteNotification(toUid: uid, type: .follow)
        }
    }
    
    static func follow2(uid: String) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        
        async let _ = try await firebaseConstants
            .FollowingCollection
            .document(currentUid)
            .collection("user-following")
            .document(uid)
            .setData([:])
        
        async let _ = try await firebaseConstants
            .FollowersCollection
            .document(uid)
            .collection("user-followers")
            .document(currentUid)
            .setData([:])
        
        NotificationViewModel.uploadNotification(toUid: uid, type: .follow)
        
        async let _ = try await updateUserFeedAfterFollow(followedUid: uid)
    }
    
    static func checkIfUserIsFollowed(uid: String, completion: @escaping(Bool) -> Void) {
        guard let currentUid = Auth.auth().currentUser?.uid else { return  }
        
        firebaseConstants.FollowingCollection.document(currentUid).collection("user-following").document(uid).getDocument{
            snapshot, _ in guard let isFollowed = snapshot?.exists else {return}
            completion(isFollowed)
        }
    }
}

extension UserService{
    static func fetchUserStats(uid: String) async throws -> UserStats{
        async let followingSnapshot = try await firebaseConstants
            .FollowingCollection
            .document(uid)
            .collection("user-following")
            .getDocuments()
        let followingCount = try await followingSnapshot.count
        
        async let followersSnapshot = try await firebaseConstants
            .FollowersCollection
            .document(uid)
            .collection("user-followers")
            .getDocuments()
        let followerCount = try await followersSnapshot.count
        
        async let postSnapshot = try await firebaseConstants
            .PostCollection
            .whereField("ownerUid", isEqualTo: uid)
            .getDocuments()
        let postsCount = try await postSnapshot.count
        
        return .init(followingCount: followingCount, followersCount: followerCount, postsCount: postsCount)
    }
}


extension UserService{
    static func fetchCount(uid: String) async throws -> PostCount{
        async let snapshot = try await firebaseConstants.PostCollection.getDocuments()
        let postCount = try await snapshot.count
        
        return .init(postCount: postCount)
    }
    
    static func updateUserFeedAfterFollow(followedUid: String) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        let snapshot = try await firebaseConstants.PostCollection.whereField("ownerUid", isEqualTo: followedUid)
            .getDocuments()
        
        for document in snapshot.documents {
            try await firebaseConstants.UsersCollection
                .document(currentUid)
                .collection("user-feed")
                .document(document.documentID)
                .setData([:])
        }
    }
    
    static func updateUserFeedAfterUnfollow(unfollowedUid: String) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        let snapshot = try await firebaseConstants.PostCollection.whereField("ownerUid", isEqualTo: unfollowedUid)
            .getDocuments()
        
        for document in snapshot.documents {
            try await firebaseConstants.UsersCollection
                .document(currentUid)
                .collection("user-feed")
                .document(document.documentID)
                .delete()
        }
    }
}

extension UserService{
    static func fetchCountFollowing(uid: String) async throws -> PostCountFollowing{
        async let snapshot = try await firebaseConstants.UsersCollection.document(uid).collection("user-feed").getDocuments()
        let postCount = try await snapshot.count
        
        return .init(postCount: postCount)
    }
    
    static func checkIfUserIsFollowed2(uid: String) async -> Bool {
        guard let currentUid = Auth.auth().currentUser?.uid else { return false }
        let collection = firebaseConstants.FollowingCollection.document(currentUid).collection("user-following")
        guard let snapshot = try? await collection.document(uid).getDocument() else { return false }
        return snapshot.exists
    }
    
    static func checkIfUserIsFollowed3(uid: String) async -> Bool {
        guard let currentUid = Auth.auth().currentUser?.uid else { return false }
        let collection = firebaseConstants.FollowingCollection.document(currentUid).collection("user-following")
        guard let snapshot = try? await collection.document(uid).getDocument() else { return false }
        return snapshot.exists
    }
    
}


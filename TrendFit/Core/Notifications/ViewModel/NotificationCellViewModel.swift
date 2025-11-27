//
//  NotificationCellViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/11/2023.
//

import SwiftUI

class NotificationCellViewModel: ObservableObject {
    @Published var notification: Notification
    
    init(notification: Notification) {
        self.notification = notification
        checkIfUserIsFollowed()
        fetchNotificationPost()
        fetchNotificationUser()
    }
    
    func follow(){
        Task{
            try await UserService.follow2(uid: notification.uid)
        }
            notification.isFollowed = true
        Task{
            try await UserService.updateUserFeedAfterFollow(followedUid: notification.uid)
        }
    }
    
    func unfollow(){
        UserService.unfollow(uid: notification.uid)
            notification.isFollowed = false
        Task{
            try await UserService.updateUserFeedAfterUnfollow(unfollowedUid:notification.uid)
        }
    }
    
    func checkIfUserIsFollowed(){
        guard notification.type == .follow else {return}
        UserService.checkIfUserIsFollowed(uid: notification.uid) { isFollowed in
            self.notification.isFollowed = isFollowed
        }
    }
    
    
    func fetchNotificationPost(){
        guard let postId = notification.postID else {return}
        
        firebaseConstants.PostCollection.document(postId).getDocument { snapshot, _ in
            self.notification.post = try? snapshot?.data(as: Post.self)
        }
    }
    
    func fetchNotificationUser(){
        firebaseConstants.UsersCollection.document(notification.uid).getDocument { snapshot , _ in
            self.notification.user = try? snapshot?.data(as: User.self)
        }
    }
}

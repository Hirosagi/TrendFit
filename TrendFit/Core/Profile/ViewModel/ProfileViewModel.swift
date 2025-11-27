//
//  ProfileViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import Foundation
import Firebase

@MainActor
class ProfileViewModel: ObservableObject{
    @Published var user: User

    init(user: User){
        self.user = user
       checkIfUserIsFollowed()
        fetchUserStats()
        Task{
            async let isCertify = await checkIfUserIsCertify()
            self.user.isCertify = await isCertify
        }
    }
    
    func fetchUserStats(){
        Task{
            self.user.stats = try await UserService.fetchUserStats(uid: user.id)
        }
    }
    
    func fetchProfileImage(){
        user.profilImageUrl = user.profilImageUrl
    }
    
   func loadUserData() {
        Task {
           async let stats = try await UserService.fetchUserStats(uid: user.id)
            self.user.stats = try await stats
            
            async let isCertify = await checkIfUserIsCertify()
            self.user.isCertify = await isCertify
       }
    }
    
}

extension ProfileViewModel{
    func follow(){
            UserService.follow(uid:user.id, fullname: user.fullname, username: user.username, profileImageUrl: user.profilImageUrl ?? "")
            user.isFollowed = true
        user.stats?.followersCount += 1
        Task{
            try await UserService.updateUserFeedAfterFollow(followedUid: user.id)
        }
    }
    
    func unfollow(){
            UserService.unfollow(uid: user.id)
            user.isFollowed = false
        user.stats?.followersCount -= 1
        Task{
            try await UserService.updateUserFeedAfterUnfollow(unfollowedUid:user.id)
        }
    }
    
    func checkIfUserIsFollowed(){
        guard !user.iscurrentUser else { return  }
        UserService.checkIfUserIsFollowed(uid: user.id) { isFollowed in
            self.user.isFollowed = isFollowed
        }
    }
    
    func checkIfUserIsCertify() async -> Bool{
        do{
            return try await AdministrateurViewModel.checkIfUserIsCertify(uid: user.id)
        }catch{
            print(error)
        }
        return false
    }
    
}

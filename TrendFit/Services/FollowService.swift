//
//  FollowService.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 04/09/2023.
//

import Foundation
import FirebaseAuth
import Firebase

struct followService{
    
    static func fetchFollowers() async throws -> [FollowUser]{
        var users = [FollowUser]()
        let snapshot = try await Firestore.firestore().collection("user").getDocuments()
        let documents = snapshot.documents
        
        for doc in documents{
            guard let user = try? doc.data(as: FollowUser.self) else {return users}
            users.append(user)
        }
        return users
    }
    
    static func fetchFollowing() async throws -> [FollowUser]{
        let snapshot = try await firebaseConstants.UsersCollection.getDocuments()
        return snapshot.documents.compactMap({try? $0.data(as: FollowUser.self)})
    }
}



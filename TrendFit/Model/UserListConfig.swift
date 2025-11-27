//
//  UserListConfig.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 05/09/2023.
//

import Foundation
import Firebase

enum UserListConfig: Hashable{
    case following(uid: String)
    case followers(uid: String)
    case explore
    
    var nagivationTitle: String{
        switch self{
        case .followers: return "followers"
        case .following: return "following"
        case .explore: return "Explore"
        }
    }
    
    var navigationTitle: String {
        switch self {
        case .followers:
            return "Followers"
        case .following:
            return "Following"
        case .explore:
            return "Explore"
        }
    }
}
    
    @MainActor
    class SearchViewModel2: ObservableObject {
        @Published var users = [User]()
        private let config: UserListConfig
        private var lastDoc: QueryDocumentSnapshot?
        
        init(config: UserListConfig) {
            self.config = config
            fetchUsers(forConfig: config)
        }
        
        func fetchUsers() async {
            guard let currentUid = Auth.auth().currentUser?.uid else { return }
            let query = firebaseConstants.UsersCollection.limit(to: 20)
                    
            if let last = lastDoc {
                let next = query.start(afterDocument: last)
                guard let snapshot = try? await next.getDocuments() else { return }
                self.lastDoc = snapshot.documents.last
                self.users.append(contentsOf: snapshot.documents.compactMap({ try? $0.data(as: User.self) }))
            } else {
                guard let snapshot = try? await query.getDocuments() else { return }
                self.lastDoc = snapshot.documents.last
                self.users = snapshot.documents
                    .compactMap({ try? $0.data(as: User.self) })
                    .filter({ $0.id != currentUid })
            }
        }
        
        func fetchUsers(forConfig config: UserListConfig) {
            Task {
                switch config {
                case .followers(let uid):
                    try await fetchFollowerUsers(forUid: uid)
                case .following(let uid):
                    try await fetchFollowingUsers(forUid: uid)
                case .explore:
                    await fetchUsers()
                }
            }
        }
        
        private func fetchFollowerUsers(forUid uid: String) async throws {
            guard let snapshot = try? await firebaseConstants.FollowersCollection.document(uid).collection("user-followers").getDocuments() else { return }
            try await fetchUsers(snapshot)
        }
        
        private func fetchFollowingUsers(forUid uid: String) async throws {
            guard let snapshot = try? await firebaseConstants.FollowingCollection.document(uid).collection("user-following").getDocuments() else { return }
            try await fetchUsers(snapshot)
        }
        
        private func fetchUsers(_ snapshot: QuerySnapshot?) async throws {
            guard let documents = snapshot?.documents else { return }
            
            for doc in documents {
                let user = try await UserService.fetchUser(withUid: doc.documentID)
                users.append(user)
            }
        }
        
        func filteredUsers(_ query: String) -> [User] {
            let lowercasedQuery = query.lowercased()
            return users.filter({
                $0.fullname.lowercased().contains(lowercasedQuery) ||
                $0.username.contains(lowercasedQuery)
            })
        }
    }


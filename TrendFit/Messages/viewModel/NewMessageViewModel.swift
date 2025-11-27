//
//  NewMessageViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import SwiftUI
import Firebase

class NewMessageViewModel: ObservableObject{
    @Published var users = [User]()
    
    init(){
        fetchUsers()
    }
    
    func fetchUsers(){
        firebaseConstants.UsersCollection.getDocuments { snapshot, _ in
            guard let documents = snapshot?.documents else {return}
            self.users = documents.compactMap({try? $0.data(as: User.self)}).filter({$0.id != Auth.auth().currentUser?.uid})
        }
    }
    
    func filteredUsers(_ query: String ) -> [User]{
        let lowercasedQuery = query.lowercased()
        return users.filter({$0.username.lowercased().contains(lowercasedQuery) ||
            $0.fullname.lowercased().contains(lowercasedQuery)})
    }
}

//
//  SearchViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import Firebase

class SearchViewModel: ObservableObject{
    @Published var users = [User]()
    
    init() {
        Task{try await fetchAllUsers()
        }
    }
    
    @MainActor
    func fetchAllUsers() async throws{
        self.users = try await UserService.fetchAllUsers()
    }
    
    func filteredUsers(_ query: String ) -> [User]{
        let lowercasedQuery = query.lowercased()
        return users.filter({$0.username.lowercased().contains(lowercasedQuery) ||
            $0.fullname.lowercased().contains(lowercasedQuery)})
    }
    
}

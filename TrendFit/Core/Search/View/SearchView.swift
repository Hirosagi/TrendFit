//
//  SearchView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 25/08/2023.
//

import SwiftUI

struct SearchView: View {
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    @StateObject var viewModel = SearchViewModel()
    var user: User
    
    var users: [User]{
        return searchText.isEmpty ? [] : viewModel.filteredUsers(searchText)
    }
    
    
    
    var body: some View {
        NavigationStack {
            UserListView(config: .explore)
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView(user: User.MOCK_USERS[0])
    }
}

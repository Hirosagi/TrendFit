//
//  UserListView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 17/09/2023.
//

import SwiftUI
    
    struct UserListView: View {
        @StateObject var viewModel: SearchViewModel2
        private let config: UserListConfig
        @State private var searchText = ""
        @Environment(\.dismiss) var dismiss
        
        init(config: UserListConfig) {
            self.config = config
            self._viewModel = StateObject(wrappedValue: SearchViewModel2(config: config))
        }
        
        var users: [User] {
            switch self.config {
            case .followers:
                return searchText.isEmpty ? viewModel.users : viewModel.filteredUsers(searchText)
            case .following:
                return searchText.isEmpty ? viewModel.users : viewModel.filteredUsers(searchText)
            case .explore:
                return searchText.isEmpty ? []: viewModel.filteredUsers(searchText)
            }
        }
        
        var body: some View {
            ZStack{
                ScrollView {
                    LazyVStack {
                        ForEach(users) { user in
                            NavigationLink(destination: ProfileView(user: user)
                                .navigationBarBackButtonHidden(true)){
                                    HStack {
                                        CircularProfileImageView(user: user, size: .small)
                                        
                                        VStack(alignment: .leading){
                                            HStack{
                                                Text(user.username)
                                                    .bold()
                                                //  if isCertify ?? false{
                                                //      Image("Certify")
                                                //         .resizable()
                                                //         .scaledToFill()
                                                //         .frame(width: 20, height: 10)
                                                // }
                                            }
                                                Text(user.fullname)

                                        }
                                        Spacer()
                                    }
                                    .foregroundColor(Color("White"))
                                    .padding(.horizontal)
                                    Spacer()
                                }
                                .id(UUID())
                        }
                        
                    }
                    .navigationTitle(config.navigationTitle)
                    .padding(.top)
                    .toolbar{
                        ToolbarItem(placement: .navigationBarLeading){
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .frame(width: 30,height: 30)
                                    .foregroundColor(Color("White"))
                            }
                        }
                    }
                }
            }
           .scrollDismissesKeyboard(.interactively)
            .searchable(text: $searchText, placement: .navigationBarDrawer)
        }
    }


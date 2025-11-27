//
//  UserListView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 29/08/2023.
//

import SwiftUI

struct UserListView: View {
    @StateObject var viewModel = SearchViewModel()
    @Binding var searchtext: String
    
    var users: [User]{
        return searchtext.isEmpty ? viewModel.users : viewModel.filteredUsers(searchtext)
    }
        var body: some View {
            ScrollView{
                LazyVStack(spacing: 14){
                    ForEach(users){ user in
                        NavigationLink(value: user){
                            HStack {
                                CircularProfileImageView(user: user, size: .small)
                                
                                VStack(alignment: .leading){
                                    Text(user.username)
                                        .bold()
                                    if let fullname = user.fullname{
                                        Text(fullname)
                                    }
                                }
                                Spacer()
                            }
                            .foregroundColor(.black)
                            .padding(.horizontal)
                        }
                    }
                }
            }
        }
    }

//struct UserListView_Previews: PreviewProvider {
//    static var previews: some View {
     //   UserListView(searchtext: $" )
//    }
//}

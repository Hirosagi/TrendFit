//
//  WhoLike.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 29/10/2023.
//

import SwiftUI

struct WhoLike: View {
    @State private var searchText = ""
    @Environment(\.dismiss) var dismiss
    var viewModel: WhoLikeViewModel
    var body: some View {
        NavigationStack {
            
            ZStack{
                ScrollView{
                    LazyVStack{
                        ForEach(searchText.isEmpty ? viewModel.users : viewModel.filteredUsers(searchText)) { user in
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
                    }
                }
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
            .navigationTitle("Like")
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
             .searchable(text: $searchText, placement: .navigationBarDrawer)
        }
    }
}


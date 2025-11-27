//
//  AdministrateurSheetFeed.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 11/09/2023.
//

import SwiftUI
import Firebase

struct AdministrateurSheetFeed: View {
    var post: Post
    @Environment(\.dismiss) var dismiss
    var user: User?
    
    private let gridItems: [GridItem] = [.init(.flexible(),
                                               spacing: 1),
                                         .init(.flexible(),
                                               spacing: 1), .init(.flexible(), spacing: 1)]
    
    var body: some View {
        NavigationStack {
            VStack{
                Text("More")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(.top, 24)
                
                Divider()
            }
            LazyVGrid(columns: gridItems, content:{
                if user?.id == Auth.auth().currentUser?.uid{
                    Button(action: {
                        Task{
                            try await PostService.deletePost(post: post)
                            dismiss()
                        }
                    }, label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundColor(Color("MoreColor"))
                                .frame(width: 120, height: 120)
                            VStack{
                                Image(systemName: "trash")
                                    .font(.system(size: 40))
                                    .foregroundColor(Color("White"))
                                Text("Delete")
                                    .padding(.horizontal, 15)
                                    .foregroundColor(Color("White"))
                                    .padding(.top, 5)
                            }
                        }
                    })
                }
                
                if post.ref{
                    NavigationLink {
                        References(post: post)
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundColor(Color("MoreColor"))
                                .frame(width: 120, height: 120)
                            VStack{
                                Image(systemName: "tshirt")
                                    .font(.system(size: 40))
                                    .foregroundColor(Color("White"))
                                Text("References")
                                    .padding(.horizontal, 15)
                                    .foregroundColor(Color("White"))
                                    .padding(.top, 5)
                            }
                        }
                    }
                }
                
                if user?.id == Auth.auth().currentUser?.uid{
                    NavigationLink {
                        WhoLike(viewModel: WhoLikeViewModel(post: post))
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundColor(Color("MoreColor"))
                                .frame(width: 120, height: 120)
                            VStack{
                                Image(systemName: "heart")
                                    .font(.system(size: 40))
                                    .foregroundColor(Color("White"))
                                Text("Likes")
                                    .padding(.horizontal, 15)
                                    .foregroundColor(Color("White"))
                                    .padding(.top, 5)
                            }
                        }
                    }
                    
                }
                
                if user?.id != Auth.auth().currentUser?.uid{
                    NavigationLink {
                        ReportView(post: post)
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundColor(Color("MoreColor"))
                                .frame(width: 120, height: 120)
                            VStack{
                                Image(systemName: "flag")
                                    .font(.system(size: 40))
                                    .foregroundColor(.red)
                                Text("Report")
                                    .padding(.horizontal, 15)
                                    .foregroundColor(.red)
                                    .padding(.top, 5)
                            }
                        }
                    }

                }
            })
            .padding(.vertical, 5)
            Spacer()
        }
    }
}

struct AdministrateurSheetFeed_Previews: PreviewProvider {
    static var previews: some View {
        AdministrateurSheetFeed(post: Post.MOCK_POSTS[0])
    }
}

//
//  FeedCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI
import Kingfisher
import Firebase

struct FeedCell: View {
    @ObservedObject var viewModel: FeedCellViewModel
    @State private var showComments = false
    @State private var showSettings = false
    @State private var showSharing = false

    public var post: Post {
        return viewModel.post
    }
    
    init(viewModel: FeedCellViewModel){
        self.viewModel = viewModel
    }
    
    private var user: User? {
        return viewModel.post.user
    }
    
    private var didLike: Bool{
        return post.didLike ?? false
    }
    
    private var didFavorite: Bool{
        return post.didFavorite ?? false
    }
    
    init(post: Post){
        self.viewModel = FeedCellViewModel(post: post)
    }
    
    @State var top = 0
    var body: some View {
        ZStack{
            VStack{
                KFImage(URL(string: post.imageUrL))
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                
            }
            VStack{
                Spacer()
                HStack{
                    VStack {
                        Spacer()
                        VStack(alignment:
                                .leading, spacing: 15){
                                    HStack{
                                        Text("\(post.user?.username ?? "")")
                                            .foregroundColor(.white)
                                            .bold()
                                        
                                        Text(post.timestamp.timestampString())
                                            .font(.footnote)
                                            .foregroundColor(.white)
                                    }
                                    Text("\(post.caption)")
                                        .foregroundColor(.white)
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 90)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 20){
                        Spacer()
                        Button(action: {
                            
                        }) {
                            //  photo de profil
                            if let user = post.user {
                                NavigationLink(destination: ProfileView(user: user)
                                    .navigationBarBackButtonHidden(true)){
                                        CircularProfileImageView(user: user, size: .xSmall)
                                    }
                            }
                            
                            
                        }
                        
                        VStack(spacing: 8){
                            Button(action: {
                                handleLikeTapped()
                            }) {
                                Image(systemName: "suit.heart.fill")
                                    .font(.title)
                                    .foregroundColor(didLike ? .red: .white)
                            }
                            if post.likeFavorite?.like ?? 0 > 0 {
                                Text("\(post.likeFavorite?.like ?? 0)")
                                    .foregroundColor(.white)
                            }
                        }
                        VStack(spacing: 8){
                            Button(action: {
                                showComments.toggle()
                            }) {
                                Image(systemName: "message.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                            }
                        }
                        
                        Button(action: {
                            handleFavoriteTapped()
                        }) {
                            
                            VStack(spacing: 8){
                                
                                Image(systemName: "bookmark.fill")
                                    .font(.title)
                                    .foregroundColor(didFavorite ? .yellow : .white)
                                
                                if post.likeFavorite?.favorite ?? 0 > 0{
                                    Text("\(post.likeFavorite?.favorite ?? 0)")
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        
                        
                        Button(action: {
                            showSharing.toggle()
                        }) {
                            
                            VStack(spacing: 8){
                                
                                Image(systemName: "arrowshape.turn.up.right.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                                
                                Text("Share")
                                    .foregroundColor(.white)
                            }
                        }
                        
                        Button(action: {
                            showSettings.toggle()
                        }) {
                            
                            VStack(spacing: 8){
                                
                                Image(systemName: "ellipsis.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.bottom, 100)
                    .padding(.trailing)
                }
            }
            
        }
        .background(Color.black.edgesIgnoringSafeArea(.all))
        .edgesIgnoringSafeArea(.all)
        .sheet(isPresented: $showComments) {
            CommentsView(post: post)
                .presentationDragIndicator(.visible)
                .presentationDetents([.height(UIScreen.main.bounds.height * 0.65)])
        }
        .sheet(isPresented: $showSettings) {
            AdministrateurSheetFeed(post: post, user: user)
                .presentationDragIndicator(.visible)
                .presentationDetents([.medium])
        }
        .sheet(isPresented: $showSharing) {
            SharingList(post: viewModel.post)
                .presentationDragIndicator(.visible)
                .presentationDetents([.height(UIScreen.main.bounds.height * 0.65)])
        }
    }
    private func handleLikeTapped(){
        Task{
            if didLike{
                try await viewModel.unlike()
            }else{
                try await viewModel.like()
            }
        }
    }
    
    private func handleFavoriteTapped(){
        Task{
            if didFavorite{
                try await viewModel.unFavorite()
            }else{
                try await viewModel.favorite()
            }
        }
    }
}
struct FeedCell_Previews: PreviewProvider {
    static var previews: some View {
        FeedCell(post: Post.MOCK_POSTS[3])
    }
}

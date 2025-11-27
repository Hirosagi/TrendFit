//
//  PostGridViewFavorite.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 10/09/2023.
//

import SwiftUI
import Kingfisher

struct PostGridViewFavorite: View {
    @StateObject var viewModel: PostGridViewModel
    
    init(user: User) {
        self._viewModel = StateObject(wrappedValue: PostGridViewModel(user: user))
    }
    
    private let gridItems: [GridItem] = [.init(.flexible(),
                                               spacing: 1),
                                         .init(.flexible(),
                                               spacing: 1), .init(.flexible(), spacing: 1)]
    
    var body: some View {
        if viewModel.FavoritePost.count != 0{
            LazyVGrid(columns: gridItems, content:{
                ForEach(viewModel.FavoritePost){
                    post in
                    NavigationLink(destination: FeedCell(viewModel: FeedCellViewModel(post: post))){
                        KFImage(URL(string: post.imageUrL))
                            .resizable()
                            .cornerRadius(15)
                            .frame(width: 125, height: 200)
                            .padding(.horizontal)
                    }
                }
            })
        }else{
            VStack{
                Image(systemName: "bookmark.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(Color.gray)
                Text("No Favorite posts yet")
                    .foregroundColor(Color.gray)
            }
            .padding(.vertical, 110)
        }
    }
}

struct PostGridViewFavorite_Previews: PreviewProvider {
    static var previews: some View {
        PostGridViewFavorite(user: User.MOCK_USERS[3])
    }
}

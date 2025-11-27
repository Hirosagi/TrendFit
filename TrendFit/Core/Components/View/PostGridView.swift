//
//  PostGridView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import SwiftUI
import Kingfisher

struct PostGridView: View {
    @StateObject var viewModel: PostGridViewModel
    
    init(user: User) {
        self._viewModel = StateObject(wrappedValue: PostGridViewModel(user: user))
    }
    
    private let gridItems: [GridItem] = [.init(.flexible(),
                                               spacing: 1),
                                         .init(.flexible(),
                                               spacing: 1), .init(.flexible(), spacing: 1)]
    
    var body: some View {
        if viewModel.posts.count != 0{
            LazyVGrid(columns: gridItems, content:{
                ForEach(viewModel.posts){
                    post in
                    NavigationLink(destination: FeedCell(viewModel: FeedCellViewModel(post: post))){
                        KFImage(URL(string: post.imageUrL))
                            .resizable()
                            .cornerRadius(15)
                            .frame(width: 125, height: 200)
                            .padding(.horizontal)
                    }
                    .id(UUID())
                }
            })
        }
        else{
            VStack{
                Image(systemName: "camera.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(Color.gray)
                Text("No posts yet")
                    .foregroundColor(Color.gray)
            }
            .padding(.vertical, 110)
            }
        }
    }

struct PostGridView_Previews: PreviewProvider {
    static var previews: some View {
        PostGridView(user: User.MOCK_USERS[0])
    }
}

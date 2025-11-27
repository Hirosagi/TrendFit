//
//  CommentsView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/09/2023.
//

import SwiftUI

struct CommentsView: View {
    @State private var commentText = ""
    @StateObject var viewModel: commentViewModel
    
    private var currentUser: User?{
        return UserService.shared.currentUser
    }
    init(post: Post){
        self._viewModel = StateObject(wrappedValue: commentViewModel(post: post))
    }
    var body: some View {
        VStack{
            Text("Comments")
                .font(.subheadline)
                .fontWeight(.semibold)
                .padding(.top, 24)
            
            Divider()
            
            ScrollView{
                LazyVStack(spacing: 24){
                    ForEach(viewModel.comments){
                        comment in CommentCell(comment: comment)
                    }
                }
            }
            .padding(.top)
            
            Divider()
            
            HStack(spacing: 12){
                CircularProfileImageView(user: currentUser, size: .small)
                
                ZStack(alignment: .trailing){
                    TextField("Add a comment...", text: $commentText, axis: .vertical)
                        .font(.footnote)
                        .padding(12)
                        .padding(.trailing, 40)
                        .overlay{
                            Capsule()
                                .stroke(Color(.systemGray5), lineWidth: 1)
                        }
                    Button {
                            uploadComment()
                    } label: {
                        Text("Post")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(Color(.systemBlue))
                    }
                    .padding(.horizontal)
                    .disabled(commentText.isEmpty)
                    .opacity(commentText.isEmpty ? 0.5 : 1)
                        
                    }
                }
            .padding(12)
            }
        }
    
    func uploadComment() {
        viewModel.uploadComment(commentText: commentText)
        viewModel.fetchComments()
        commentText = ""
    }
    }

struct CommentsView_Previews: PreviewProvider {
    static var previews: some View {
        CommentsView(post: Post.MOCK_POSTS[2])
    }
}

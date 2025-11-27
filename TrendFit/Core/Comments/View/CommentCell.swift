//
//  CommentCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/09/2023.
//

import SwiftUI
import Kingfisher

struct CommentCell: View {
    
    let comment: Comment
    
    private var user: User?{
        return comment.user
    }
    var body: some View {
        HStack{
            if comment.profileImageUrl != nil{
                KFImage(URL(string: comment.profileImageUrl!))
                    .resizable()
                    .scaledToFill()
                    .frame(width: 45, height: 45)
                    .clipShape(Circle())
            }else{
                Image("UserDefault")
                    .resizable()
                    .frame(width: 45, height: 45)
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 4){
                HStack(spacing: 2){
                    Text(comment.username)
                        .fontWeight(.semibold)
                    
                    Text(comment.timestamp.timestampString())
                        .foregroundColor(.gray)
                }
                Text(comment.commentText)
            }
            .font(.caption)
            
            Spacer()
        }
        .padding(.horizontal)
    }
}


struct CommentCell_Previews: PreviewProvider {
    static var previews: some View {
        CommentCell(comment: dev.comment)
    }
}

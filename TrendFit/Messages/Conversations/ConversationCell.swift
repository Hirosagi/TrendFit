//
//  UserCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 08/09/2023.
//

import SwiftUI
import Kingfisher

struct ConversationCell: View {
    @ObservedObject var viewModel: ConversationCellView
    
    var body: some View {
        if let user = viewModel.message.user{
            NavigationLink(destination: ChatView(user: user)) {
                VStack {
                    HStack{
                        if let photo = viewModel.chatPartnerProfileImageUrl{
                            KFImage(photo)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 48, height: 48)
                                .clipShape(Circle())
                        }else{
                                Image("UserDefault")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 48, height: 48)
                                    .clipShape(Circle())
                        }
                        
                        VStack(alignment: .leading, spacing: 4){
                            Text(viewModel.fullname)
                                .font(.system(size: 14, weight: .semibold))
                            
                            if viewModel.message.isMessage{
                                Text("\(viewModel.message.isFromCurrentUser ? "You: \(viewModel.message.text)" : viewModel.message.text)")
                                    .font(.system(size: 14))
                            }else{
                                Text(viewModel.message.isFromCurrentUser ? "You: A post" : "A post")
                                    .font(.system(size: 14))
                            }
                        }
                        .foregroundColor(Color("White"))
                        Spacer()
                    }
                    .padding(.horizontal)
                    Divider()
                }
                .padding(.top)
            }
        }
    }
}


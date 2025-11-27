//
//  MessageView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 08/09/2023.
//

import SwiftUI
import Kingfisher

struct MessageView: View {
    let viewModel: MessageViewModel
    
    var body: some View {
        HStack{
            if viewModel.isMessage{
                if viewModel.isFromCurrentUser{
                    Spacer()
                    
                    Text(viewModel.message.text)
                        .padding(12)
                        .background(Color("Violet"))
                        .font(.system(size: 15))
                        .clipShape(ChatBubble(isFromCurrentUser: true))
                        .foregroundColor(.white)
                        .padding(.leading, 100)
                        .padding(.horizontal)
                }else{
                    HStack(alignment: .bottom){
                        if let photo = viewModel.profileImageUrl{
                            KFImage(photo)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                        }else{
                            Image("UserDefault")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                        }
                        
                        Text(viewModel.message.text)
                            .padding(12)
                            .background(Color("ConversationColor"))
                            .font(.system(size: 15))
                            .clipShape(ChatBubble(isFromCurrentUser: false))
                            .foregroundColor(Color("White"))
                    }
                    .padding(.horizontal)
                    // .padding(.trailing, 80)
                    
                    Spacer()
                }
            }else{
                if viewModel.isFromCurrentUser{
                    Spacer()
                    NavigationLink {
                        KFImage(URL(string: viewModel.message.text))
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                    } label: {
                        KFImage(URL(string: viewModel.message.text))
                            .resizable()
                            .cornerRadius(15)
                            .frame(width: 125, height: 200)
                            .padding(12)
                            .padding(.leading, 100)
                            .padding(.horizontal)
                    }

                    
                }else{
                    HStack(alignment: .bottom){
                        if let photo = viewModel.profileImageUrl{
                            KFImage(photo)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                        }else{
                            Image("UserDefault")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                        }
                        NavigationLink {
                            KFImage(URL(string: viewModel.message.text))
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                        } label: {
                            KFImage(URL(string: viewModel.message.text))
                                .resizable()
                                .cornerRadius(15)
                                .frame(width: 125, height: 200)
                                .padding(12)
                        }
                    }
                    .padding(.horizontal)
                    // .padding(.trailing, 80)
                    
                    Spacer()
                }
            }
        }
    }
}



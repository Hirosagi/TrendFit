//
//  NotificationCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/11/2023.
//

import SwiftUI
import Kingfisher

struct NotificationCell: View {
    @State private var showPostImage = false
    @ObservedObject var viewModel: NotificationCellViewModel
    var isFollowed: Bool {return viewModel.notification.isFollowed ?? false}
    
    init(viewModel: NotificationCellViewModel) {
        self.viewModel = viewModel
    }
    
    private var buttonTitle: String{
            return isFollowed ? "Following": "Follow"

    }
    
    private var buttonBackgrounColor: Color{
        if isFollowed{
            return Color("FollowColor")
        }else{
            return Color("Violet")
        }
    }
    
    private var buttonForegroundColor: Color{
        if isFollowed{
            return Color("White")
        }else{
            return .white
        }
    }
    
    private var buttonBorderColor: Color{
        if isFollowed{
            return Color("buttonForegroundColor")
        }else{
            return .clear
        }
    }
    
    var body: some View {
        HStack{
            
            NavigationLink {
                if let user = viewModel.notification.user{
                    ProfileView(user: user)
                        .navigationBarBackButtonHidden()
                }
                } label: {
                    if let image = viewModel.notification.profileImageUrl{
                        KFImage(URL(string: image))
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
                }
  
            if viewModel.notification.type != .signaler{
                Text(viewModel.notification.username).font(.system(size: 16, weight: .semibold)) +
                Text(viewModel.notification.type.notificationMessage)
                    .font(.system(size: 15))
            }else{
                Text(viewModel.notification.username).font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.red) +
                Text(": \(viewModel.notification.report ?? "")")
                    .font(.system(size: 15))
            }
            
            Spacer()

            if viewModel.notification.type != .follow{
                NavigationLink {
                    if let post = viewModel.notification.post{
                        FeedCell(post: post)
                    }
                } label: {
                    if let post = viewModel.notification.post{
                        KFImage(URL(string: post.imageUrL))
                            .resizable()
                            .scaledToFill()
                            .frame(width: 48, height: 48)
                            .clipped()
                    }
                }

            }else{
                Button {
                    isFollowed ? viewModel.unfollow() : viewModel.follow()
                } label: {
                    Text(buttonTitle)
                        .fontWeight(.semibold)
                        .frame(width: 120, height: 35)
                        .background(buttonBackgrounColor)
                        .foregroundColor(buttonForegroundColor)
                        .cornerRadius(30 )
                        .overlay(RoundedRectangle(cornerRadius: 30)
                            .stroke(buttonBorderColor, lineWidth: 1))
                }

            }
        }
        .padding(.horizontal)
        Divider()
    }
}


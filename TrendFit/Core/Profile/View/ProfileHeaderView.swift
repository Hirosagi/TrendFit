//
//  ProfileHeaderView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import SwiftUI
import Firebase

struct ProfileHeaderView: View {
    @ObservedObject var viewModel: ProfileViewModel
    @State private var showEditProfile =  false
    
    private var user: User{
        return viewModel.user
    }
    
    private var isFollowed: Bool{
        return user.isFollowed ?? false
    }
    
    private var isCertify: Bool{
        return  user.isCertify ?? false
    }
    
    private var stats: UserStats{
        return user.stats ?? .init(followingCount: 0, followersCount: 0, postsCount: 0)
    }
    
    private var buttonTitle: String{
        if user.iscurrentUser{
            return "Edit Frofile"
        }else{
            return isFollowed ? "Following": "Follow"
        }
    }
    
    private var buttonBackgrounColor: Color{
        if user.iscurrentUser || isFollowed{
            return Color("FollowColor")
        }else{
            return Color("Violet")
        }
    }
    
    private var buttonForegroundColor: Color{
        if user.iscurrentUser || isFollowed{
            return Color("White")
        }else{
            return .white
        }
    }
    
    private var buttonBorderColor: Color{
        if user.iscurrentUser || isFollowed{
            return Color("buttonForegroundColor")
        }else{
            return .clear
        }
    }

    
    var body: some View {
            VStack{
                
                HStack(spacing: 8){
                    
                    NavigationLink(destination: UserListView(config: UserListConfig.followers(uid: viewModel.user.id)).navigationBarBackButtonHidden(true)) {
                        UserStatVIew(value: stats.followersCount, title: "Followers")
                    }
                    .id(UUID())
                    .foregroundColor(Color("White"))
                    
                        CircularProfileImageView(user: user, size: .large)

                    NavigationLink(destination: UserListView(config: UserListConfig.following(uid: viewModel.user.id)).navigationBarBackButtonHidden(true)) {
                        UserStatVIew(value: stats.followingCount, title: "Following")
                    }
                    .id(UUID())
                    .foregroundColor(Color("White"))
                    
                }
                .padding(.bottom, 20)
                
                VStack(spacing: 30){
                    HStack{
                            
                                Text(user.fullname)
                                    .fontWeight(.bold)
                        if isCertify{
                            Image("Certify")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 20, height: 10)
                        }
                    }
                    if let bio = user.bio{
                        Text(bio)
                    }
                }
                .padding(.bottom, 30)
                
                
                Button {
                    if user.iscurrentUser{
                        showEditProfile.toggle()
                    }else{
                        handleFollowTapped()
                    }
                } label: {
                    Text(buttonTitle)
                        .fontWeight(.semibold)
                        .frame(width: 180, height: 60)
                        .background(buttonBackgrounColor)
                        .foregroundColor(buttonForegroundColor)
                        .cornerRadius(30 )
                        .overlay(RoundedRectangle(cornerRadius: 30)
                            .stroke(buttonBorderColor, lineWidth: 1))
                }
                Divider()
                    .padding(.top, 20)
            }
           .fullScreenCover(isPresented: $showEditProfile) {
                EditProfileView(user: $viewModel.user)
            }
        }
    
    func handleFollowTapped(){
        if isFollowed{
            viewModel.unfollow()
        }else{
            viewModel.follow()
        }
    }
}

extension UINavigationController: UIGestureRecognizerDelegate {
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1
    }
}



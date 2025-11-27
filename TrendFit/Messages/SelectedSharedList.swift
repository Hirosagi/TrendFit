//
//  SelectedSharedList.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/10/2023.
//

import SwiftUI
import Kingfisher

struct SelectedSharedList: View {
    @ObservedObject var viewModel: SelectGroupMembersViewModel
    var body: some View {
        ScrollView(.horizontal){
            HStack{
                ForEach(viewModel.selectedUsers) { selectableUser in
                    ZStack(alignment: .topTrailing, content: {
                        VStack {
                            if let ImageUrl = selectableUser.user.profilImageUrl{
                                
                                KFImage(URL(string: ImageUrl))
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60,height: 60)
                                    .clipShape(Circle())
                                .shadow(color: .gray, radius: 4, x: 0, y: 2)
                            }else{
                                Image("UserDefault")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60,height: 60)
                                    .clipShape(Circle())
                                .shadow(color: .gray, radius: 4, x: 0, y: 2)
                            }
                            Text(selectableUser.user.fullname)
                                .font(.system(size: 11, weight: .semibold))
                                .multilineTextAlignment(.center)
                        }.frame(width: 64)
                        
                        Button {
                            viewModel.selectUser(selectableUser, isSelected: false)
                        } label: {
                            Image(systemName: "xmark")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 10, height: 10)
                                .padding(4)
                        }
                        .background(Color(.gray))
                        .foregroundColor(.white)
                        .clipShape(Circle())
                    })
                        
                    }
                }
            }
        .animation(.spring(), value: 0)
        .padding()
        }
    }


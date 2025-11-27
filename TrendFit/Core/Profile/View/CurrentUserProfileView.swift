//
//  CurrentUserProfileView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import SwiftUI

struct CurrentUserProfileView: View {
    @State private var selection = 0
    @State private var showSettings = false
    @ObservedObject var viewModel: ProfileViewModel
    @ObservedObject var viewModel2: EditProfileViewModel
    let user: User
    
    var body: some View {
        NavigationStack{
            ScrollView{
                ProfileHeaderView(viewModel: viewModel)
                SegmentedControl(selection: $selection)
                if selection == 0{
                    PostGridView(user: user)
                }else{
                    PostGridViewFavorite(user: user)
                }
            }
            .navigationTitle(user.username)
                .navigationBarTitleDisplayMode(.inline)
                .onAppear{
                    viewModel.loadUserData()
                }
                .refreshable {
                    viewModel.loadUserData()
                }
                .toolbar{
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            showSettings.toggle()
                        } label: {
                            Image(systemName: "line.3.horizontal")
                                .foregroundColor(Color("White"))
                        }
                    }
                }
                .sheet(isPresented: $showSettings) {
                    SettingsView()
                    .presentationDragIndicator(.visible)
                }
            }
        }
    }


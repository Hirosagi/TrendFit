//
//  MainTabView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI

struct MainTabView: View {
    let user: User
    @State private var selectedIndex = 0
    var body: some View {
        
        TabView(selection: $selectedIndex){
            FeedView(user: user)
                .onAppear(){
                    selectedIndex = 0
                }
                .tabItem {
                    Image(systemName: "tshirt")
                }.tag(0)
            
            ConversationsView()
                .onAppear(){
                    selectedIndex = 1
                }
                .tabItem(){
                    Image(systemName: "message")
                    
                }.tag(1)

            
            ImageToPost(tabIndex: $selectedIndex)
                .onAppear(){
                    selectedIndex = 2
                }
                .tabItem {
                    Image(systemName: "plus.circle")
                }.tag(2)
            
            NotificationView()
                .onAppear(){
                    selectedIndex = 3
                }
                .tabItem {
                    Image(systemName: "heart")
                }.tag(3)
            
            CurrentUserProfileView(viewModel: ProfileViewModel(user: user), viewModel2: EditProfileViewModel(user: user), user: user)
                .onAppear(){
                    selectedIndex = 4 
                }
                .tabItem {
                    Image(systemName: "person")
                }.tag(4)
        }
        .onAppear(){
        }
                .accentColor(Color("Violet"))
            }
        }
struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView(user: User.MOCK_USERS[0])
    }
}

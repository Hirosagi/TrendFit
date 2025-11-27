//
//  ProfileView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI
import Firebase
import UIKit

struct ProfileView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selection = 0
    @State private var settingSheet = false
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: ProfileViewModel
    
    let user: User
    
    init(user: User) {
        self.user = user
        self.viewModel = ProfileViewModel(user: user)
    }
    
    
    var body: some View {
        NavigationStack{
            
            ScrollView{
                
                ProfileHeaderView(viewModel: viewModel)
    
                PostGridView(user: user)
                    .navigationTitle(user.username)
                .navigationBarTitleDisplayMode(.inline)}
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading){
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .frame(width: 30,height: 30)
                            .foregroundColor(Color("White"))
                    }
                        .toolbar {
                            if  Auth.auth().currentUser?.uid == "6NrXqvevxccp0JkA35zLjejXTyt1"{
                                ToolbarItem(placement: .navigationBarTrailing) {
                                    Button {
                                        settingSheet.toggle()
                                    } label: {
                                        Image(systemName: "line.3.horizontal")
                                            .foregroundColor(Color("White"))
                                    }
                                }
                            }
                        }
                }
            }
            .sheet(isPresented: $settingSheet) {
                AdministrateurSheetProfile(userId: user.id)
                    .presentationDragIndicator(.visible)
            }
        }
    }
}


    struct ProfileView_Previews: PreviewProvider {
        static var previews: some View {
            ProfileView(user: User.MOCK_USERS[1])
        }
    }

//
//  SharingList.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/10/2023.
//

import SwiftUI

struct SharingList: View {
    @State private var searchText = ""
    @ObservedObject var viewModel = SelectGroupMembersViewModel()
    @State var post: Post
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack {
                if !viewModel.selectedUsers.isEmpty{
                    SelectedSharedList(viewModel: viewModel)
                }
                ScrollView{
                    VStack{
                        ForEach(searchText.isEmpty ? viewModel.selectableUsers : viewModel.filteredUser(searchText)){ selectableUser in
                            
                            Button {
                                viewModel.selectUser(selectableUser, isSelected: !selectableUser.isSelected)
                            } label: {
                                SelectableUserCell(viewModel: SelectableUserCellViewModel(selectableUser: selectableUser))
                            }

                        }
                    }
                    .navigationTitle("Share")
                    .navigationBarTitleDisplayMode(.inline)
                }
                .searchable(text: $searchText, placement: .navigationBarDrawer)
                
                if !viewModel.selectedUsers.isEmpty{
                    nextButton
                }
            }
        }
    }
    
    var nextButton: some View {
        Button {
            sendMessage()
        } label: {
            HStack{
                Spacer()
                Image(systemName: "paperplane")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .foregroundColor(Color.blue)
                    .padding(.horizontal)
            }
        }

    }
        
    
    func sendMessage(){
        viewModel.sendMessage(post)
        dismiss()
    }
}

struct SharingList_Previews: PreviewProvider {
    static var previews: some View {
        SharingList(post: Post.MOCK_POSTS[0])
    }
}

//
//  NewMessageView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 08/09/2023.
//

import SwiftUI

struct NewMessageView: View {
    @State var text = ""
    @Binding var showChatView: Bool
    @Environment(\.dismiss) var dismiss
    @Binding var user: User?
    @ObservedObject var viewModel = NewMessageViewModel()
    
    var users: [User]{
        return text.isEmpty ? viewModel.users : viewModel.filteredUsers(text)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack(alignment: .leading){
                    ForEach(users){ user in
                        Button {
                            showChatView.toggle()
                            self.user = user
                            dismiss()
                        } label: {
                            UserCellConv(user: user)
                        }

                    }
                }
            }
            .searchable(text: $text, prompt: "Search...")
        }
    }
}


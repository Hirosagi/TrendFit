//
//  ConversationsView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import SwiftUI

struct ConversationsView: View {
    @State private var showNewMessageView = false
    @State private var showChatView = false
    @State private var  searchText = ""
    @State var selectedUser: User?
    @ObservedObject var viewModel = ConversationViewModel()
    
    var body: some View {
        
        NavigationStack {
            ZStack(alignment: .bottomTrailing){
                
                if selectedUser != nil{
                    NavigationLink(value: selectedUser, label: {})
                }
                
                ScrollView{
                if viewModel.recentMessages.count != 0{
                        VStack(alignment: .leading){
                            ForEach(viewModel.recentMessages){ message in
                                ConversationCell(viewModel: ConversationCellView(message))
                                    .onAppear(perform: {
                                        viewModel.fetchRecentMessages()
                                    })
                            }
                        }
                    
                }else{
                    VStack{
                        Image(systemName: "message.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .foregroundColor(Color.gray)
                        Text("No messages yet")
                            .foregroundColor(Color.gray)
                    }
                    .padding(.vertical, 200)
                }
                }
                Button {
                    showNewMessageView.toggle()
                } label: {
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                        .padding()
                }
                .background(Color("Violet"))
                .foregroundColor(.white)
                .clipShape(Circle())
                .padding()
                .sheet(isPresented: $showNewMessageView, content: {
                    NewMessageView(showChatView: $showChatView, user: $selectedUser)
                })
                
            }
            .navigationTitle("Chats")
            .navigationDestination(isPresented: $showChatView){
                if let user = selectedUser{
                    ChatView(user: user)
                }
            }
            .refreshable {
                viewModel.fetchRecentMessages()
            }
        }
    }
}

struct ConversationsView_Previews: PreviewProvider {
    static var previews: some View {
        ConversationsView()
    }
}

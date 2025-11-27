//
//  ChatView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 08/09/2023.
//

import SwiftUI

struct ChatView: View {
    @State var text = ""
    @ObservedObject var viewModel: ChatViewModel
    private let user: User

    init(user: User){
        self.user = user
        self.viewModel = ChatViewModel(user: user)
    }
    
    var body: some View {
     //.onAppear {
        // Faites défiler vers la fin lorsque le contenu est chargé
    //    proxy.scrollTo(viewModel.messages.last?.id, anchor: .bottom)
  // }
        VStack {
            ScrollViewReader { value in
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(viewModel.messages) { message in
                            MessageView(viewModel: MessageViewModel(message))
                                .id(message.id)
                        }
                    }.padding(.top)
                }
                .onAppear {
                //Faites défiler vers la fin lorsque le contenu est chargé
                 value.scrollTo(viewModel.messages.last?.id, anchor: .bottom)
             }
                .onReceive(viewModel.$messageToSetVisible, perform: { id in
                    value.scrollTo(id)
                })
            .navigationTitle(user.fullname)
            .navigationBarTitleDisplayMode(.inline)
            .padding(.vertical)
        }

                ZStack(alignment: .trailing){
                    TextField("Your message...", text: $text, axis: .vertical)
                        .font(.footnote)
                        .padding(12)
                        .padding(.trailing, 40)
                        .overlay{
                            Capsule()
                                .stroke(Color(.systemGray5), lineWidth: 1)
                        }
                    Button(action: sendMessage, label: {
                        Text("Send")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(Color(.systemBlue))
                    })
                    .padding(.horizontal)
                }
                .padding(.top, -22)
            }
        }
    func sendMessage(){
        viewModel.sendMessage(text)
        text = ""
    }
}

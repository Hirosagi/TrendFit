//
//  ChatViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import Foundation
import Firebase

class ChatViewModel: ObservableObject{
    
    @Published var messages = [Message]()
    @Published var messageToSetVisible: String?
    
    let user: User
    
    init(user: User){
        self.user = user
        fetchMessages()
    }
    
    func fetchMessages() {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
                
        let query = firebaseConstants.MessagesCollection
            .document(currentUid)
            .collection(user.id)
            .order(by: "timestamp", descending: false)
        
        query.addSnapshotListener { snapshot, error in
            guard let changes = snapshot?.documentChanges.filter({ $0.type == .added }) else { return }
            let messages = changes.compactMap({ try? $0.document.data(as: Message.self) })
            
            self.messages.append(contentsOf: messages)
                        
            for (index, message) in self.messages.enumerated() where message.fromId != currentUid {
                self.messages[index].user = self.user
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    self.messageToSetVisible = self.messages.last?.id
                }
            }
        }
    }
        
        func sendMessage(_ messageText: String){
            guard let currentUid = Auth.auth().currentUser?.uid else {return}
            
            let currentUserRef = firebaseConstants.MessagesCollection.document(currentUid).collection(user.id).document()
            
            let chatPartnerRef = firebaseConstants.MessagesCollection.document(user.id).collection(currentUid)
            
            let recentCurrentRef = firebaseConstants.MessagesCollection.document(currentUid).collection("recent-messages").document(user.id)
            let recentPartnerRef = firebaseConstants.MessagesCollection.document(user.id).collection("recent-messages").document(currentUid)
            
            let messageId = currentUserRef.documentID
            
            let data : [String: Any] = ["text": messageText,
                                        "fromId": currentUid,
                                        "toId": user.id,
                                        "read": false,
                                        "timestamp": Timestamp(date: Date()),
                                        "isMessage": true]
            
            currentUserRef.setData(data)
            chatPartnerRef.document(messageId).setData(data)
            
            recentCurrentRef.setData(data)
            recentPartnerRef.setData(data)
            
        }
    }


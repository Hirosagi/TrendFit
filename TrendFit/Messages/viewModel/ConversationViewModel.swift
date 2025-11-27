//
//  ConversationViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import SwiftUI
import Firebase

class ConversationViewModel: ObservableObject{
    @Published var recentMessages = [Message]()
    private var recentMessagesDictionary = [String: Message]()
    
    init(){
        fetchRecentMessages()
    }
    
    // .collection("recent-messages")
    func fetchRecentMessages(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let query = firebaseConstants.MessagesCollection.document(uid).collection("recent-messages")
        query.order(by: "timestamp", descending: true)
        
        query.getDocuments { snapshot, _ in
            guard let documents = snapshot?.documents else { return }
            
            documents.forEach { document in
                let uid = document.documentID
                guard var message = try? document.data(as: Message.self) else { return }
                
                firebaseConstants.UsersCollection.document(uid).getDocument { snapshot, _ in
                    guard let user = try? snapshot?.data(as: User.self) else { return }
                    message.user = user
                    self.recentMessagesDictionary[uid] = message
                    self.recentMessages = Array(self.recentMessagesDictionary.values)
                        .sorted(by: { $0.timestamp.dateValue() > $1.timestamp.dateValue() })
                }
            }
        }
    }
}

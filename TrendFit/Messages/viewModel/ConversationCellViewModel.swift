//
//  ConversationCellViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import SwiftUI
import Firebase

class ConversationCellView: ObservableObject{
    @Published var message: Message
    
    init(_ message: Message){
        self.message = message
        fetchUser()
    }
    
    var chatPartnerId: String{
        return message.fromId == Auth.auth().currentUser?.uid ? message.toId : message.fromId
    }
    
    var chatPartnerProfileImageUrl: URL?{
        guard let user  = message.user else {return nil}
        if let photo = user.profilImageUrl{
            return URL(string: photo)
        }else{
            return nil
        }
    }
    
    var fullname: String{
        guard let user = message.user else {return ""}
        return user.fullname
    }
    
    func fetchUser(){
        firebaseConstants.UsersCollection.document(chatPartnerId).getDocument { snapshot, _ in
            self.message.user = try? snapshot?.data(as: User.self)
        }
    }
}

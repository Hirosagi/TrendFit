//
//  MessageViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 09/09/2023.
//

import Foundation
import Firebase

struct MessageViewModel{
    let message: Message
    var posts = [Post]()

    
    init(_ message: Message){
        self.message = message
    }
    
    var currentUid: String{
        return Auth.auth().currentUser?.uid ?? ""
    }
    
    var isFromCurrentUser: Bool{
        return message.fromId == currentUid
    }
    
    var profileImageUrl: URL?{
        guard let profileImageUrl = message.user?.profilImageUrl else {return nil}
        return URL(string: profileImageUrl)
    }
    
    var isMessage: Bool{
        return message.isMessage
    }
}

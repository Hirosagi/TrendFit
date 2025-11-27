//
//  SelectGroupMembersViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/10/2023.
//

import Foundation
import Firebase
import SwiftUI

class SelectGroupMembersViewModel: ObservableObject{
    @Published var selectableUsers = [selectableUser]()
    @Published var selectedUsers = [selectableUser]()
    
    init(){
        fetchUsers()
    }
    func fetchUsers(){
        firebaseConstants.UsersCollection.getDocuments { snapshot, _ in
            guard let documents = snapshot?.documents else {return}
            let users = documents.compactMap({try? $0.data(as: User.self)}).filter({$0.id != Auth.auth().currentUser?.uid})
            
            self.selectableUsers = users.map({selectableUser(user: $0)})
        }
    }
    
    func selectUser(_ user: selectableUser, isSelected: Bool){
        guard let index = selectableUsers.firstIndex(where: {$0.id == user.id}) else {return}
        
        selectableUsers[index].isSelected = isSelected
        
        if isSelected{
            selectedUsers.append(selectableUsers[index])
        }else{
            selectedUsers.removeAll(where: {$0.id == user.id})
        }
    }
    
    func filteredUser(_ query: String) -> [selectableUser]{
        let lowercaseQuery = query.lowercased()
        
        return selectableUsers.filter({
            $0.user.fullname.contains(lowercaseQuery) || $0.user.username.contains(lowercaseQuery)
        })
    }
    
    func sendMessage(_ post: Post){
        guard let currentUid = Auth.auth().currentUser?.uid else {return}
        
        for user in selectedUsers{
            let currentUserRef = firebaseConstants.MessagesCollection.document(currentUid).collection(user.id).document()
            
            let chatPartnerRef = firebaseConstants.MessagesCollection.document(user.id).collection(currentUid)
            
            let recentCurrentRef = firebaseConstants.MessagesCollection.document(currentUid).collection("recent-messages").document(user.id)
            let recentPartnerRef = firebaseConstants.MessagesCollection.document(user.id).collection("recent-messages").document(currentUid)
            
            let messageId = currentUserRef.documentID
            
            let data : [String: Any] = ["text": post.imageUrL,
                                        "fromId": currentUid,
                                        "toId": user.id,
                                        "read": false,
                                        "timestamp": Timestamp(date: Date()),
                                        "isMessage": false]
            
            currentUserRef.setData(data)
            chatPartnerRef.document(messageId).setData(data)
            
            recentCurrentRef.setData(data)
            recentPartnerRef.setData(data)
        }
        
    }
}

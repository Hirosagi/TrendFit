//
//  NotificationViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/11/2023.
//

import SwiftUI
import Firebase

class NotificationViewModel: ObservableObject{
    @Published var notifications = [Notification]()
    
    init(){
        fechNotifications()
    }
    
     func fechNotifications(){
        guard let uid = Auth.auth().currentUser?.uid else {return}
        
        let query = firebaseConstants.NotificationsCollection.document(uid).collection("user-notifications").order(by: "timestamp", descending: true)
        
         query.getDocuments(completion: { snapshot, _ in
             guard let documents = snapshot?.documents else {return}
             self.notifications = documents.compactMap({ try? $0.data(as: Notification.self)
             })
         })
    }
    
    static func uploadNotification(toUid uid: String, type: NotificationType, post: Post? = nil){
        guard let user = UserService.shared.currentUser else {return}
        
        
        let data: [String: Any?] = ["timestamp": Timestamp(date: Date()),
                                   "username": user.username,
                                //"id": notificationRef.documentID,
                                   "uid": user.id ,
                                   "profileImageUrl": user.profilImageUrl ?? nil,
                                   "type": type.rawValue,
                                   "postID": post?.id]
        firebaseConstants.NotificationsCollection.document(uid).collection("user-notifications").addDocument(data: data as [String : Any])
    }
    
    static func uploadReport(type: NotificationType, post: Post? = nil, report: String){
        guard let user = UserService.shared.currentUser else {return}
        
        
        let data: [String: Any?] = ["timestamp": Timestamp(date: Date()),
                                   "username": user.username,
                                //"id": notificationRef.documentID,
                                   "uid": user.id ,
                                    "report": report,
                                   "profileImageUrl": user.profilImageUrl ?? nil,
                                   "type": type.rawValue,
                                   "postID": post?.id]
        firebaseConstants.NotificationsCollection.document("lh06Ub3ajHhChLelghkrkmdTqp52").collection("user-notifications").addDocument(data: data as [String : Any])
    }
    
    static func deleteNotification(toUid uid: String, type: NotificationType, postId: String? = nil) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        
        let snapshot = try await firebaseConstants
            .NotificationsCollection
            .document(uid)
            .collection("user-notifications")
            .whereField("uid", isEqualTo: currentUid)
            .getDocuments()
        
        for document in snapshot.documents {
            let notification = try? document.data(as: Notification.self)
            guard notification?.type == type else { return }
            
            if postId != nil {
                guard postId == notification?.postID else { return }
            }
            
            try await document.reference.delete()
        }
    }
}

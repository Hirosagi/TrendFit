//
//  CommentsViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import SwiftUI
import Firebase
import FirebaseFirestoreSwift

@MainActor
class commentViewModel: ObservableObject{
    @Published var comments = [Comment]()
    
    private let post: Post
    private let service: commentService
    
    init(post: Post){
        self.post = post
        self.service = commentService(postId: post.id)
        fetchComments()
    }
    func uploadComment(commentText: String){
        guard let user = UserService.shared.currentUser else {return}
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let comment = Comment(
            postOwnerUid: post.ownerUid,
            commentText: commentText,
            PostId: post.id,
            timestamp: Timestamp(),
            commentOwnerUid: uid,
            profileImageUrl: user.profilImageUrl ?? nil,
            username: user.username
            
        )
        
        guard let commentData = try? Firestore.Encoder().encode(comment) else { return }
        
            firebaseConstants
            .PostCollection
            .document(post.id)
            .collection("post-comments")
            .addDocument(data: commentData){
                error in if let error = error{
                    print("error\(error)")
                    return
                }
            }
        
        NotificationViewModel.uploadNotification(toUid: post.ownerUid, type: .comment, post: post)
        NotificationViewModel().fechNotifications()
    }
    
    func fetchComments(){
        let query = firebaseConstants
            .PostCollection
            .document(post.id)
            .collection("post-comments")
            .order(by: "timestamp", descending: true)
        
        query.addSnapshotListener { snapshot, _ in
            snapshot?.documentChanges.forEach({ change in
                guard let addedDocs = snapshot?.documentChanges.filter({$0.type == .added}) else {return}
                
                self.comments = addedDocs.compactMap({ try? $0.document.data(as: Comment.self) })
            })
        }

        }
    }

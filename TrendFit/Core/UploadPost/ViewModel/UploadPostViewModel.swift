//
//  UploadPostViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import PhotosUI
import SwiftUI
import Firebase

@MainActor
class UploadPostViewModel: ObservableObject{
    
    @Published var Tshirt = ""
    @Published var Pantalon = ""
    @Published var Veste = ""
    @Published var Chaussure = ""
    @Published var Other = ""
    @Published var ref = false
    
    @Published var postImage: Image?
    
    func uploadPost(caption: String, uiImage: UIImage?) async throws{
        guard let uid = Auth.auth().currentUser?.uid else {return}
        guard let uiImage = uiImage else {return}
        guard var user = UserService.shared.currentUser else {return}
        
        let postRef = firebaseConstants.PostCollection.document()
        guard let imageUrl = try await ImageUploader.uploadImage(image: uiImage, type: .post) else {return}
        let post = Post(id: postRef.documentID, ownerUid: uid, caption: caption, comments: 0, imageUrL: imageUrl, timestamp: Timestamp(), user: user, ref: ref, top: Tshirt, bottom: Pantalon, jacket: Veste, shoe: Chaussure, other: Other)
        guard let encodedPost = try? Firestore.Encoder().encode(post) else {return}
        try await PostService.updateUserFeedsAfterPost(postId: postRef.documentID)
        try await postRef.setData(encodedPost)
        
       // user.count?.postCount += 1
       // user.countF?.postCount = 1
    }
}


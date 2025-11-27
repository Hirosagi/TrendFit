//
//  EditProfileViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 28/08/2023.
//

import PhotosUI
import Firebase
import SwiftUI
import Firebase
import FirebaseFirestore
import FirebaseStorage

@MainActor
class EditProfileViewModel: ObservableObject{
    @Published var user: User
    @Published var profileImage: Image?
    @Published var fullname = ""
    @Published var bio = ""
    
    init(user: User) {
        self.user = user
        
        self.fullname = user.fullname
        
        if let bio = user.bio{
            self.bio = bio
        }
    }

    
    func updateProfileImage(_ uiImage: UIImage) async throws {
        let imageUrl = try? await ImageUploader.uploadImage(image: uiImage, type: .profile)
        user.profilImageUrl = imageUrl
    }
    
    func updateUserData(_ uiImage: UIImage?) async throws{
        // update profile if change
        
        var data = [String: Any]()
        
        if let uiImage = uiImage{
            try? await updateProfileImage(uiImage)
            data["profilImageUrl"] = user.profilImageUrl
        }


        // update name if change
        if !fullname.isEmpty && user.fullname != fullname{
            user.fullname = fullname
            data["fullname"] = fullname
        }
        
        // update bio if change
        if !bio.isEmpty && user.bio != bio{
            user.bio = bio
            data["bio"] = bio
        }
        
        if !data.isEmpty {
            try await firebaseConstants.UsersCollection.document(user.id).updateData(data)
        }
    }
    
}

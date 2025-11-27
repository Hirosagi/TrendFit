//
//  AuthService.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import FirebaseAuth
import FirebaseFirestoreSwift
import Firebase

class AuthService{
    
    @Published var userSession: FirebaseAuth.User?

    var errorMessage: String? = nil
    static let shared = AuthService()
    
    init(){
        Task{try await loadUserData()}
    }
    
    @MainActor
    func login(withEmail email: String, password: String) async throws{
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            self.userSession = result.user
            try await loadUserData()

    }
    
    @MainActor
    func createUser(email: String, password: String,  username: String, fullname: String) async throws{
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            self.userSession = result.user
            await uploadUserData(uid: result.user.uid, username: username, email: email, fullname: fullname)
            
            try await result.user.sendEmailVerification()
            
        }catch{
            print("DEBUG: failed to register user with error \(error.localizedDescription)")
        }
    }
    
    @MainActor
    func loadUserData() async throws {
        self.userSession = Auth.auth().currentUser
        guard (userSession?.uid) != nil else {return}
        try await UserService.shared.fetchCurrentUser()
    }
    
    func signout(){
        try? Auth.auth().signOut()
        self.userSession = nil
        UserService.shared.currentUser = nil
    }
    
    private func uploadUserData(uid: String, username: String, email: String, fullname: String) async{
        let user = User(id: uid, username: username, fullname: fullname, email: email)
        UserService.shared.currentUser = user
        guard let encodedUser = try? Firestore.Encoder().encode(user) else{return}
        
        try? await firebaseConstants.UsersCollection.document(user.id).setData(encodedUser)
    }
    
}


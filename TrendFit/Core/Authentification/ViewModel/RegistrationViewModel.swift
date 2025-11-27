//
//  RegistrationViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import Firebase

class RegistrationModel: ObservableObject{

    @Published var username = "".lowercased()
    @Published var email = ""
    @Published var password = ""
    @Published var fullname = ""
    @Published var emailIsValid = false
    @Published var usernameIsValid = false
    @Published var isLoading = false
    @Published var emailValidationFailed = false
    @Published var usernameValidationFailed = false
    @Published var didSendResetPasswordLink = false
    @Published var emailIsUsed = false
    
    @MainActor
        func createUser() async throws{
            try await AuthService.shared.createUser(email: email, password: password, username: username.lowercased(), fullname: fullname)
        
        username = "".lowercased()
        email = ""
        password = ""
        fullname = ""
    }
    
    @MainActor
    func validateEmail() async throws {
        self.isLoading = true
        self.emailValidationFailed = false
        
        let snapshot = try await firebaseConstants
            .UsersCollection
            .whereField("email", isEqualTo: email)
            .getDocuments()
        
        self.emailValidationFailed = !snapshot.isEmpty
        self.emailIsValid = snapshot.isEmpty
        
        self.isLoading = false
    }
    
    @MainActor
    func validateEmailReset() async throws {
        self.isLoading = true
        
        let snapshot = try await firebaseConstants
            .UsersCollection
            .whereField("email", isEqualTo: email)
            .getDocuments()
        
        self.emailIsUsed = snapshot.isEmpty
        
        self.isLoading = false
    }
    
    @MainActor
    func validateUsername() async throws {
        self.isLoading = true
        self.usernameValidationFailed = false
        
        let snapshot = try await firebaseConstants
            .UsersCollection
            .whereField("username", isEqualTo: username.lowercased())
            .getDocuments()
        
        self.usernameValidationFailed = !snapshot.isEmpty
        self.usernameIsValid = snapshot.isEmpty
        self.isLoading = false
    }
    
    func resetPassword(withEmail email: String){
        Auth.auth().sendPasswordReset(withEmail: email){
            error in if let error = error{
              self.isLoading = true
            self.emailIsUsed = false
                print("Failed to send link ith error \(error.localizedDescription)")
            self.emailIsUsed = true
                self.isLoading = false
                return
            }
            print("Send")
        }
    }
}

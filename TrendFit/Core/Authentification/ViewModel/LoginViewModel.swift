//
//  LoginViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import Firebase

@MainActor
class ModelViewModel: ObservableObject{
    @Published var email = ""
    @Published var password = ""
    @Published var authService = AuthService.shared
    @Published var isLoading = false
    @Published var IncorrectPassword = false
    var errorMessage: String? = nil
    
    
    func signIn() async throws{
       do{
           try await AuthService.shared.login(withEmail: email, password: password)
       }
        catch{
            self.IncorrectPassword = true
            print("DEBUG: failed to log in user with error \(error.localizedDescription)")
            errorMessage = ("\(error.localizedDescription)")
        }
    }
}

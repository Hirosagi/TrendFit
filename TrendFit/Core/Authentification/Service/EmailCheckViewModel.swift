//
//  EmailCheckViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 30/08/2023.
//

import SwiftUI
import Firebase

class EmailCheckViewModel: ObservableObject {
    func isEmailTaken(email: String) -> Bool {
        var isTaken = false
        
        let group = DispatchGroup()
        group.enter()
        
        Auth.auth().fetchSignInMethods(forEmail: email) { (methods, error) in
            defer {
                group.leave()
            }
            
            if let error = error {
                print("Error fetching sign-in methods: \(error.localizedDescription)")
                return
            }
            
            if let signInMethods = methods, !signInMethods.isEmpty {
                isTaken = true
            }
        }
        
        group.wait()
        return isTaken
    }
}


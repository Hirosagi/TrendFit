//
//  AdministrateurViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 13/09/2023.
//

import Foundation
import Firebase

struct AdministrateurViewModel{
    
    static func certify(uid: String){
        async var _ =
        Firestore.firestore().collection("Certify-User")
            .document(uid)
            .setData([:])
    }
    
    static func checkIfUserIsCertify(uid: String) async throws -> Bool{
        
        let snapshot = try await Firestore.firestore().collection("Certify-User").document(uid).getDocument()
        
        return snapshot.exists
    }
}

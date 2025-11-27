//
//  DeveloperPreview.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/09/2023.
//

import SwiftUI
import Firebase

extension PreviewProvider{
    static var dev: DeveloperPreview{
        return DeveloperPreview.shared
    }
}

class DeveloperPreview{
    static let shared = DeveloperPreview()
    
    let comment = Comment(postOwnerUid: "123", commentText: "Test comment for now", PostId: "3214", timestamp: Timestamp(), commentOwnerUid: "5678", profileImageUrl: "bhfcjdnk", username: "jin")
}

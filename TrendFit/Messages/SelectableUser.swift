//
//  SelectableUser.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/10/2023.
//

import Foundation

struct selectableUser: Identifiable {
    let user: User
    var isSelected: Bool = false
    
    var id: String {
        return user.id 
    }
    
}

//
//  SelectableUserCellViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/10/2023.
//

import SwiftUI

struct SelectableUserCellViewModel {
    let selectableUser: selectableUser
    
    var profileImageURL: URL?{
        if let imageUrl = selectableUser.user.profilImageUrl{
            return URL(string: imageUrl)
        }else{
            return nil
        }
    }
    
    var selectedImageName: String{
        return selectableUser.isSelected ? "checkmark.circle.fill" : "circle"
    }
    
    var username: String{
        return selectableUser.user.username
    }
    
    var fullname: String{
        return selectableUser.user.fullname
    }
    
    var selectedImageForegroundColor: Color{
        selectableUser.isSelected ? .blue: .gray
    }
}

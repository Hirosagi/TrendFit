//
//  CircularProfileImageView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 29/08/2023.
//

import SwiftUI
import Kingfisher

enum profileImageSize{
    case xSmall
    case small
    case medium
    case large
    
    var dimension: CGFloat{
        switch self {
        case .xSmall:
            return 55
        case .small:
            return 45
        case .medium:
            return 64
        case .large:
            return 100
        }
    }
}

struct CircularProfileImageView: View {
    var user: User?
    let size: profileImageSize
    
    var body: some View {
        if let imageUrl = user?.profilImageUrl{
            KFImage(URL(string: imageUrl))
                .resizable()
                .scaledToFill()
                .frame(width: size.dimension, height: size.dimension)
                .clipShape(Circle())
        }else{
           Image("UserDefault")
                .resizable()
                .frame(width: size.dimension, height: size.dimension)
                .clipShape(Circle())
        }
    }
}

struct CircularProfileImageView_Previews: PreviewProvider {
    static var previews: some View {
        CircularProfileImageView(user: User.MOCK_USERS[0], size: .large)
    }
}

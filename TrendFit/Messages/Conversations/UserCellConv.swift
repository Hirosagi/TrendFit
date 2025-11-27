//
//  UserCellConv.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 08/09/2023.
//

import SwiftUI
import Kingfisher

struct UserCellConv: View {
    let user: User
    var body: some View {
        VStack {
            HStack{
                if let imageUrl = user.profilImageUrl{
                    KFImage(URL(string: imageUrl))
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                }else{
                    Image("UserDefault")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                }
                
                VStack(alignment: .leading, spacing: 4){
                    Text(user.username)
                        .font(.system(size: 14, weight: .semibold))
                    Text(user.fullname)
                        .font(.system(size: 14))
                }
                .foregroundColor(Color("White"))
                Spacer()
            }
            .padding(.horizontal)
        }
        .padding(.top)
    }
}

struct UserCellConv_Previews: PreviewProvider {
    static var previews: some View {
        UserCellConv(user: User.MOCK_USERS[0])
    }
}

//
//  FollowingCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 04/09/2023.
//

import SwiftUI

struct FollowingCell: View {
    var body: some View {
        HStack{
            Image("UserDefault")
                .resizable()
                .scaledToFill()
                .frame(width: 55, height: 55)
                .clipShape(Circle())
            VStack{
                Text("Marion").font(.system(size: 18, weight: .semibold))
                Text("Mama")
                    .font(.system(size: 17))
            }
            
            Spacer()
            Button {
                
            } label: {
                Text( "Follow")
                    .fontWeight(.semibold)
                    .frame(width: 130, height: 40)
                    .background( Color("Violet"))
                    .foregroundColor( .white)
                    .cornerRadius(30 )
                    .overlay(RoundedRectangle(cornerRadius: 20)
                        .stroke( .clear, lineWidth: 1))
            }

        }
        .padding(.horizontal)
    }
}

struct FollowingCell_Previews: PreviewProvider {
    static var previews: some View {
        FollowingCell()
    }
}

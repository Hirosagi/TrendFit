//
//  UserStatVIew.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI

struct UserStatVIew: View {
    let value: Int
    let title: String
    
    var body: some View {
        VStack{
            Text("\(value)")
                .fontWeight(.semibold)
            Text(title)
                .font(.footnote)
        }
        .opacity(value == 0 ? 0.5 : 1.0)
        .frame(width: 120)
    }
}

struct UserStatVIew_Previews: PreviewProvider {
    static var previews: some View {
        UserStatVIew(value: 4, title: "followers")
    }
}

//
//  SettingsView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 10/09/2023.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        VStack{
            Button(action: {
                AuthService.shared.signout()
            }, label: {
                HStack{
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 40))
                    Text("Log out")
                        .padding(.horizontal, 15)
                    Spacer()
                }
            })
            .padding(.horizontal)       .foregroundColor(Color("White"))
            Divider()
            Spacer()
        }
        .padding(.vertical, 40)
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}

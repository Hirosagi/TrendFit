//
//  AdministrateurSheetProfile.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 11/09/2023.
//

import SwiftUI

struct AdministrateurSheetProfile: View {
    var userId: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack{
            Button(action: {
                    AdministrateurViewModel.certify(uid: userId)
                dismiss()
            }, label: {
                HStack{
                    Image("Certify")
                        .resizable()
                        .frame(width: 50, height: 50)
                        .scaledToFill()
                    Text("Certify")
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

struct AdministrateurSheetProfile_Previews: PreviewProvider {
    static var previews: some View {
        AdministrateurSheetProfile(userId: "nfjcke")
    }
}

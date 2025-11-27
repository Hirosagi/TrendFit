//
//  InputView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 23/08/2023.
//

import SwiftUI

struct InputView: View {
    @Binding var text: String
    let title: String
    let placeholder: String
    let imageindex: Int
    var isSecureField = false
    @State var isVisible = false
    var minletter = false
    var images = ["email", "passwordc", "User"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .foregroundColor(Color("colorConnection"))
            
            if minletter && isSecureField{
                Text("Your password must be at least 6 characters in lenght")
                    .font(.footnote)
                    .foregroundColor(.gray)
                HStack(){
                    Image(images[imageindex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: 10, height: 25)
                        .padding(.horizontal)
                    
                    SecureField(placeholder, text: $text)
                        .font(.system(size: 14))
                }
                .padding(.horizontal, -6)
                .padding(.bottom, -5.0)
            }else if isSecureField{
                HStack{
                    Image(images[imageindex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: 10, height: 25)
                        .padding(.horizontal)
                    if isVisible{
                        TextField(placeholder, text: $text)
                            .font(.system(size: 14))
                    }else{
                        SecureField(placeholder, text: $text)
                            .font(.system(size: 14))
                    }
                    
                    Button {
                        isVisible.toggle()
                        print("ok")
                    } label: {
                        Image(systemName: !isVisible ?  "eye" : "eye.slash")
                            .foregroundColor(Color("colorConnection"))
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal)
                    }

                    
                }
                .padding(.horizontal, -6)
                .padding(.bottom, -5.0)
            } else{
                HStack(){
                    Image(images[imageindex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: 10, height: 25)
                        .padding(.horizontal)
                    
                    TextField(placeholder, text: $text)
                        .font(.system(size: 14))
                }
                .padding(.horizontal, -6)
                .padding(.bottom, -5.0)
            }
            Divider()
        }
    }
}

struct InputView_Previews: PreviewProvider {
    static var previews: some View {
        InputView(text: .constant(""), title: "Email Adress", placeholder: "name@exemple.com", imageindex: 0, isSecureField: true, minletter: true)
    }
}

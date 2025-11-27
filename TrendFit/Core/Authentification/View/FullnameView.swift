//
//  FullnameView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 07/09/2023.
//

import SwiftUI

struct FullnameView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: RegistrationModel
    
    var body: some View {
        ZStack{
            Color("colorBackground")
                .ignoresSafeArea(.all)
            VStack{
                Image("trendfitLogo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 150, height: 150)
                    .padding(.vertical, 32)
                
                Text("Name")
                    .padding(.top, -50)
                    .bold()
                    .font(.system(size: 27))
                
                Text("Choose a name for your account.")
                    .font(.system(size: 16))
                    .padding(.top, -15)
                
                    
                InputView(text: $viewModel.fullname, title: "Name", placeholder: "Enter your name", imageindex: 2)
                    .autocapitalization(.none)
                    .padding(.vertical)
                    .padding(.horizontal)
                
                NavigationLink{
                    PasswordView()
                    .navigationBarBackButtonHidden(true)
                } label: {
                    HStack{
                        Text("Next")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(width: UIScreen.main.bounds.width - 240, height: 60)
                    .background(Color("Violet"))
                    .cornerRadius(40)
                    .padding(.top, 40)
                }
                Spacer()
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .frame(width: 30,height: 30)
                            .foregroundColor(Color("White"))
                    }
                }
            }
        }
    }
}

struct FullnameView_Previews: PreviewProvider {
    static var previews: some View {
        FullnameView()
    }
}

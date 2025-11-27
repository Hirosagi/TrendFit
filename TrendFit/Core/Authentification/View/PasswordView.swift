//
//  PasswordView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 07/09/2023.
//

import SwiftUI

struct PasswordView: View {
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
                
                Text("Create a password")
                    .padding(.top, -50)
                    .bold()
                    .font(.system(size: 27))
                
                Text("Choose a password for your account.")
                    .font(.system(size: 16))
                    .padding(.top, -15)
                
                    
                InputView(text: $viewModel.password, title: "Password", placeholder: "Enter your password", imageindex: 1, isSecureField: true)
                    .autocapitalization(.none)
                    .padding(.vertical)
                    .padding(.horizontal)
                
                NavigationLink{
                    CompleteSignUpView()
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
                .disabled(!formIsValid)
                .opacity(formIsValid ? 1.0 : 0.5)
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

extension PasswordView: AuthenticationFormProtocol {
    var formIsValid: Bool {
        return !viewModel.password.isEmpty && viewModel.password.count > 5
    }
}

struct PasswordView_Previews: PreviewProvider {
    static var previews: some View {
        PasswordView()
    }
}

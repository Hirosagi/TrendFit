//
//  ResetPassword.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 11/09/2023.
//

import SwiftUI

struct ResetPassword: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: RegistrationModel
    @Binding var email: String
    
  //  init(email: String){
  //      self.email = email
   // }
    var body: some View {
        ZStack{
            Color("colorBackground")
                .ignoresSafeArea(.all)
            VStack{
                Image("trendfitLogo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 240)
                    .padding(.vertical, 32)
                
                Text("Reset your password")
                    .padding(.top, -50)
                    .bold()
                    .font(.system(size: 27))
                
                VStack(spacing: 24){
                    ZStack(alignment: .trailing){
                        InputView(text: $email, title: "Email Address", placeholder: "name@exemple.com", imageindex: 0)
                            .autocapitalization(.none)
                            .padding(.top, -30)
                            .onChange(of: email) { newText in
                                if viewModel.emailIsUsed{
                                    viewModel.emailIsUsed.toggle()
                                }
                                        }
                        
                        if viewModel.isLoading {
                            ProgressView()
                                .padding(.trailing, 40)
                                .padding(.top, -10)
                        }
                        
                        if viewModel.emailIsUsed {
                            Image(systemName: "xmark.circle.fill")
                                .imageScale(.large)
                                .fontWeight(.bold)
                                .foregroundColor(Color(.systemRed))
                                .padding(.trailing, 40)
                                .padding(.top, -10)
                        }
                    }

                }
                .padding(.horizontal)
                .padding(.top, 17)
                
                if viewModel.emailIsUsed {
                    Text("This email is not in use. Please try again.")
                        .font(.caption)
                        .foregroundColor(Color(.systemRed))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 28)
                }
                
                Button(){
                    viewModel.emailIsUsed = false
                    viewModel.resetPassword(withEmail: email)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        if !viewModel.emailIsUsed{
                            dismiss()
                        }
                    }
                } label: {
                    HStack{
                        Text("Send Reset Password Link")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(width: UIScreen.main.bounds.width - 130, height: 60)
                    .background(Color("Violet"))
                    .cornerRadius(40)
                    .padding(.top, 40)
                }
                .disabled(!formIsValid)
                .opacity(formIsValid ? 1.0 : 0.5)
                Spacer()
                }
                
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

extension ResetPassword: AuthenticationFormProtocol {
    var formIsValid: Bool {
        return !email.isEmpty
        && email.contains("@")
        && email.contains(".")
    }
}


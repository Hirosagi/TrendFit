//
//  LoginView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 23/08/2023.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = ModelViewModel()
    @State var incorrectpas : String? = nil
    var authService = AuthService.shared
    var secureField = true
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color("colorBackground")
                    .ignoresSafeArea(.all)
                VStack{
                    Image("trendfitLogo")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 240)
                        .padding(.vertical, 32)
                    
                    Text("Sign in to Trendfit")
                        .padding(.top, -50)
                        .bold()
                        .font(.system(size: 27))
                    
                    VStack(spacing: 24){
                        InputView(text: $viewModel.email, title: "Email Address", placeholder: "name@exemple.com", imageindex: 0)
                            .autocapitalization(.none)
                            .padding(.top, -30)
                        
                        InputView(text: $viewModel.password, title: "Password", placeholder: "Enter your Password", imageindex: 1, isSecureField: secureField)
                            .onChange(of: viewModel.email) { newText in
                                if viewModel.IncorrectPassword{
                                    viewModel.IncorrectPassword.toggle()
                                }
                            }
                            .onChange(of: viewModel.password) { newText in
                                if viewModel.IncorrectPassword{
                                    viewModel.IncorrectPassword.toggle()
                                }
                            }
                        if viewModel.IncorrectPassword{
                            Text("Incorrect password, please try again or you can reset your password.")
                                .multilineTextAlignment(.center)
                                .foregroundColor(.red)
                                .font(.system(size: 14))
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 17)
                    
                    
                    Button(){
                    } label: {
                        HStack {
                            Spacer()
                            NavigationLink {
                                ResetPassword(email: $viewModel.email)
                                    .navigationBarBackButtonHidden(true)
                            } label: {
                                Text("Forgotten Password?")
                                    .foregroundColor(.blue)
                                    .font(.system(size: 15))
                                    .padding()
                                    .padding(.top, -10)
                            }

                        }
                    }
                    Button(){
                        Task {try await viewModel.signIn()}
                    } label: {
                        HStack{
                            Text("Sign In")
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
                    
                    NavigationLink {
                        emailView()
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        HStack{
                            Text("Don’t have an account? / ")
                            
                                .foregroundColor(Color("colorConnection"))
                            Text("Sign Up")
                                .bold()
                        }
                    }
                    
                }
            }
        }
        
    }
}
    
extension LoginView: AuthenticationFormProtocol {
        var formIsValid: Bool {
            return !viewModel.email.isEmpty
            && viewModel.email.contains("@")
            && !viewModel.password.isEmpty
            && viewModel.password.count > 5
        }
    }

    
    struct LoginView_Previews: PreviewProvider {
        static var previews: some View {
            LoginView()
        }
    }

//
//  emailView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 07/09/2023.
//

import SwiftUI

struct emailView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: RegistrationModel
    @State private var showCreateUsernameView = false
    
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
                
                Text("Sign up to Trendfit")
                    .padding(.top, -50)
                    .bold()
                    .font(.system(size: 27))
                
                Text("Pick up an email address for your account.")
                    .font(.system(size: 16))
                    .padding(.top, -15)
                
                ZStack(alignment: .trailing) {
                    InputView(text: $viewModel.email, title: "Email Address", placeholder: "name@exemple.com", imageindex: 0)
                        .padding(.vertical)
                        .padding(.horizontal)
                        .autocapitalization(.none)
                        .onChange(of: viewModel.email) { newText in
                            if viewModel.emailValidationFailed{
                                viewModel.emailValidationFailed.toggle()
                            }
                        }
                    
                    if viewModel.isLoading {
                        ProgressView()
                            .padding(.trailing, 40)
                            .padding(.top, 14)
                    }
                    
                    if viewModel.emailValidationFailed {
                        Image(systemName: "xmark.circle.fill")
                            .imageScale(.large)
                            .fontWeight(.bold)
                            .foregroundColor(Color(.systemRed))
                            .padding(.trailing, 40)
                            .padding(.top, 14)
                    }
                    
                }
                
                if viewModel.emailValidationFailed {
                    Text("This email is already in use. Please login or try again.")
                        .font(.caption)
                        .foregroundColor(Color(.systemRed))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 28)
                }
                
                Button {
                    Task {
                        try await viewModel.validateEmail()
                    }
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
            .onReceive(viewModel.$emailIsValid, perform: { emailIsValid in
                if emailIsValid {
                    self.showCreateUsernameView.toggle()
                }
            })
            .navigationDestination(isPresented: $showCreateUsernameView, destination: {
                UsernameView()
                    .navigationBarBackButtonHidden(true)
            })
            .onAppear {
                showCreateUsernameView = false
                viewModel.emailIsValid = false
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

extension emailView: AuthenticationFormProtocol {
    var formIsValid: Bool {
        return !viewModel.email.isEmpty
        && viewModel.email.contains("@")
        && viewModel.email.contains(".")
    }
}

struct emailView_Previews: PreviewProvider {
    static var previews: some View {
        emailView()
    }
}

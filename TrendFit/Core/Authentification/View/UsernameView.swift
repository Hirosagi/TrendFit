//
//  UsernameView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 07/09/2023.
//

import SwiftUI

struct UsernameView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: RegistrationModel
    @State private var showCreatePasswordView = false
    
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
                
                Text("Create username")
                    .padding(.top, -50)
                    .bold()
                    .font(.system(size: 27))
                
                Text("Choose an username for your account.")
                    .font(.system(size: 16))
                    .padding(.top, -15)
                
                ZStack(alignment: .trailing) {
                    InputView(text: $viewModel.username, title: "Username", placeholder: "Enter your username", imageindex: 2)
                        .autocapitalization(.none)
                        .padding(.vertical)
                        .padding(.horizontal)
                        .onChange(of: viewModel.username) { newText in
                            if viewModel.usernameValidationFailed{
                                viewModel.usernameValidationFailed.toggle()
                            }
                        }
                    
                    if viewModel.isLoading {
                        ProgressView()
                            .padding(.trailing, 40)
                            .padding(.top, 14)
                    }
                    
                    if viewModel.usernameValidationFailed {
                        Image(systemName: "xmark.circle.fill")
                            .imageScale(.large)
                            .fontWeight(.bold)
                            .foregroundColor(Color(.systemRed))
                            .padding(.trailing, 40)
                            .padding(.top, 14)
                    }
                }
                
                if viewModel.usernameValidationFailed {
                    Text("This username is already in use. Please login or try again.")
                        .font(.caption)
                        .foregroundColor(Color(.systemRed))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 28)
                }
                
                Button{
                    Task {
                        try await viewModel.validateUsername()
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
            .onReceive(viewModel.$usernameIsValid, perform: { usernameIsValid in
                if usernameIsValid {
                    self.showCreatePasswordView.toggle()
                }
            })
            .navigationDestination(isPresented: $showCreatePasswordView, destination: {
                FullnameView()
                    .navigationBarBackButtonHidden(true)
            })
            .onAppear {
                showCreatePasswordView = false
                viewModel.usernameIsValid = false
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

extension UsernameView: AuthenticationFormProtocol {
    var formIsValid: Bool {
        return !viewModel.username.isEmpty
    }
}

struct UsernameView_Previews: PreviewProvider {
    static var previews: some View {
        UsernameView()
    }
}

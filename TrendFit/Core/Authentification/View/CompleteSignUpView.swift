//
//  CompleteSignUpView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 25/08/2023.
//

import SwiftUI

struct CompleteSignUpView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: RegistrationModel
    var body: some View {
        ZStack{
            Color("colorBackground")
                .ignoresSafeArea(.all)
            VStack(){
                Image("trendfitLogo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 240)
                    .padding(.vertical, 32)
                
                VStack(spacing: 30) {
                    Text("Welcome to Trendfit, \(viewModel.username)")
                        .padding(.top, -50)
                        .bold()
                        .font(.system(size: 27))
                        .multilineTextAlignment(.center)
                    
                    
                    Text("Click below to complete registration and using Trendfit")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 17))
                        .padding(.bottom, -15)
                    
                }
                
                VStack(spacing: 24){
                    
                    Button {
                        Task{try await viewModel.createUser()}
                    } label: {
                        HStack{
                            
                            Text("Complete Sign Up")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.white)
                        .frame(width: UIScreen.main.bounds.width - 80, height: 60)
                    }
                    .background(Color("Violet"))
                    .cornerRadius(40)
                    .padding(.top, 30)
                    
                    Spacer()
                    
                    
                }
            }
        }
    }
}

struct CompleteSignUpView_Previews: PreviewProvider {
    static var previews: some View {
        CompleteSignUpView()
    }
}

//
//  EditProfileView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var user: User
    @State var selectedImage: UIImage?
    @State var profileImage: Image?
    @State private var ImagePickerPresented = false
    @StateObject var viewModel: EditProfileViewModel
    @State var isLoading = false
    
    init(user: Binding<User>) {
        self._user = user
        self._viewModel = StateObject(wrappedValue: EditProfileViewModel(user: user.wrappedValue))
    }
    
    func loadImage(){
        guard let selectedImage = selectedImage else {return}
        profileImage = Image(uiImage: selectedImage)
    }
    
    var body: some View {
        VStack{
            VStack{
                HStack{
                    Button("Cancel"){
                        dismiss()
                    }
                    
                    Spacer()
                    Text("Edit Profile")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    Spacer()
                
                }
                .padding(.horizontal)
                
                Divider()
            }
            VStack{
                
            Button {
                ImagePickerPresented.toggle()
            } label: {
                VStack{
                    if let image = profileImage{
                        image
                            .resizable()
                            .clipShape(Circle())
                            .frame(width: 100, height: 100)
                    }else{
                        CircularProfileImageView(user: viewModel.user, size: .large)
                    }
                    
                    Text("Edit profile picture")
                        .font(.system(size: 14))
                        .fontWeight(.semibold)
                }
            }
            
                
                Divider()
                
                
                    .padding(.vertical, 8)
                
                VStack{
                    EditProfileRowView(title: "Name", placeholder: "Enter your name...", text: $viewModel.fullname)
                    
                    EditProfileRowView(title: "Bio", placeholder: "Enter your bio...", text: $viewModel.bio)
                }
                
                if !isLoading{
                    Button {
                        Task{try await viewModel.updateUserData(selectedImage)}
                        isLoading = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            dismiss()
                            isLoading = false
                        }
                    } label: {
                        Text("Done")
                            .fontWeight(.semibold)
                            .frame(width: 180, height: 60)
                            .background(Color("Violet"))
                            .foregroundColor(.white)
                            .cornerRadius(30 )
                            .overlay(RoundedRectangle(cornerRadius: 30)
                                .stroke(.clear, lineWidth: 1))
                            .padding(.vertical, 40)
                    }
                }else{
                    ProgressView()
                }
                Spacer()
            }
            .onReceive(viewModel.$user, perform: { user in
                self.user = user
            })
            .sheet(isPresented: $ImagePickerPresented, onDismiss: loadImage) {
                ImagePicker(image: $selectedImage)
            }
        }
    }
    
    struct EditProfileRowView: View {
        let title: String
        let placeholder: String
        @Binding var text: String
        var body: some View {
            HStack {
                Text(title)
                    .padding(.leading,8)
                    .frame (width: 100, alignment: .leading)
                VStack {
                    TextField(placeholder,text:$text)
                    Divider()
                }
            }
            .font(.subheadline)
            .frame(height:36)
        }
    }
}



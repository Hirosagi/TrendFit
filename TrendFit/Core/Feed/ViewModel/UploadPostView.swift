//
//  UploadPostView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 12/06/2024.
//

import SwiftUI

struct UploadPostView: View {
    
    @State var postImage: Image?
    @State var bio: String = ""
    @State var isReferences: Bool = false
    @State var text: String = ""
    @State var selectedImage: UIImage?
    @StateObject var viewModel = UploadPostViewModel()
    
    
    var body: some View {
        VStack{
            HStack{
                if postImage != nil{
                    if let image = postImage{
                        image
                            .resizable()
                            .cornerRadius(15)
                            .frame(width: 140, height: 200)
                            .padding(.horizontal)
                    }
                }
                Spacer()
                
                TextField("Enter your caption...", text: $bio, axis: .vertical)
            }
            
            Toggle("Réferences", isOn: $isReferences)
                .padding(.horizontal)
            
            if isReferences{
                VStack{
                VStack(alignment: .leading){
                    Text("title")
                        .foregroundColor(Color("colorConnection"))
                        .padding(.horizontal)
                        
                    HStack{
                        Image("dxcfvg")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                        TextField("placeholder", text: $text)
                    }
                    Divider()
                        .padding(.horizontal)
                }
                
                VStack(alignment: .leading){
                    Text("title")
                        .foregroundColor(Color("colorConnection"))
                        .padding(.horizontal)
                        
                    HStack{
                        Image("dxcfvg")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                        TextField("placeholder", text: $text)
                    }
                    Divider()
                        .padding(.horizontal)
                }
                
                VStack(alignment: .leading){
                    Text("title")
                        .foregroundColor(Color("colorConnection"))
                        .padding(.horizontal)
                        
                    HStack{
                        Image("dxcfvg")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                        TextField("placeholder", text: $text)
                    }
                    Divider()
                        .padding(.horizontal)
                }
                
                VStack(alignment: .leading){
                    Text("title")
                        .foregroundColor(Color("colorConnection"))
                        .padding(.horizontal)
                        
                    HStack{
                        Image("dxcfvg")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                        TextField("placeholder", text: $text)
                    }
                    Divider()
                        .padding(.horizontal)
                }
                
                VStack(alignment: .leading){
                    Text("title")
                        .foregroundColor(Color("colorConnection"))
                        .padding(.horizontal)
                        
                    HStack{
                        Image("dxcfvg")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                        TextField("placeholder", text: $text)
                    }
                    Divider()
                        .padding(.horizontal)
                }
                    
                }
            }
            
            Button(action: {
                Task{
                    try await viewModel.uploadPost(caption:bio, uiImage: selectedImage)
                    
                }
            }, label: {
                Text("Post")
                    .fontWeight(.semibold)
                    .frame(width: 180, height: 60)
                    .background(Color("Violet"))
                    .foregroundColor(.white)
                    .cornerRadius(30 )
                    .overlay(RoundedRectangle(cornerRadius: 30)
                        .stroke(.clear, lineWidth: 1))
            })
            .padding(.vertical, 40)
            
            Spacer()
        }
    }
    
    func  clearPostDataAndReturnToFeed() {
        bio = ""
        postImage = nil
        //tabIndex = 0
    }
}
        

#Preview {
    UploadPostView(viewModel: UploadPostViewModel())
}

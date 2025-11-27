//
//  ImageToPost.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 31/10/2023.
//

import SwiftUI

struct ImageToPost: View {
    @State private var ImagePickerPresented = false
    @State var selectedImage: UIImage?
    @State var postImage: Image?
    @Binding var tabIndex: Int
    
    func loadImage(){
        guard let selectedImage = selectedImage else {return}
        postImage = Image(uiImage: selectedImage)
    }
    
    func clearPostDataAndReturnToFeed(){
        tabIndex = 0
        postImage = nil
        selectedImage = nil
        
    }
    
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Button {
                        clearPostDataAndReturnToFeed()
                    } label: {
                        Text("Cancel")
                    }
                    Spacer()
                    
                    Text("New Post")
                        .fontWeight(.semibold)
                    
                    Spacer()
                    NavigationLink {
                        UploadPostView(postImage: postImage, selectedImage: selectedImage)
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        Text("Next")
                            .fontWeight(.semibold)
                    }
                }
                VStack{
                    if postImage != nil{
                        if let image = postImage{
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        }
                    }
                    else{
                        Spacer()
                    }
                }
                
                .onAppear{
                    ImagePickerPresented.toggle()
                }
                .sheet(isPresented: $ImagePickerPresented, onDismiss: loadImage) {
                    ImagePicker(image: $selectedImage)
                }
            }
        }
    }
}


struct ImageToPost_Previews: PreviewProvider {
    static var previews: some View {
        ImageToPost(tabIndex: .constant(0))
    }
}

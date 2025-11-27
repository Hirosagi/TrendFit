//
//  References.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 31/10/2023.
//

import SwiftUI

struct References: View {
    @State var post: Post
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12){
                if !post.top.isEmpty{
                VStack(alignment: .leading, spacing: 12){
                    Text("Top")
                    HStack{
                        Image(systemName: "tshirt")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal, 6)
                            Text(post.top)
                        }
                    }
                    .padding(.horizontal)
                    Divider()
                        .padding(.horizontal)
                }
                if !post.bottom.isEmpty{
                VStack(alignment: .leading, spacing: 12){
                    Text("Bottom")
                    HStack{
                        Image("trousers")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal, 6)
                            Text(post.bottom)
                        }
                    }
                    .padding(.horizontal)
                    Divider()
                        .padding(.horizontal)
                }
                
                if !post.jacket.isEmpty{
                VStack(alignment: .leading, spacing: 12){
                    Text("Jacket")
                    HStack{
                        Image("jacket")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal, 6)
                            Text(post.jacket)
                        }
                    }
                    .padding(.horizontal)
                    Divider()
                        .padding(.horizontal)
                }
               
                if !post.shoe.isEmpty{
                VStack(alignment: .leading, spacing: 12){
                    Text("Shoe")
                    HStack{
                        Image("Sneakers")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal, 6)
                            Text(post.shoe)
                        }
                    }
                    .padding(.horizontal)
                    Divider()
                        .padding(.horizontal)
                }
                
                if !post.other.isEmpty{
                VStack(alignment: .leading, spacing: 12){
                    Text("Other")
                    HStack{
                        Image(systemName: "ellipsis.circle")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 10, height: 25)
                            .padding(.horizontal, 6)
                            Text(post.other)
                        }
                    }
                    .padding(.horizontal)
                    Divider()
                        .padding(.horizontal)
                }
                Spacer()
            }
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading){
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .frame(width: 30,height: 30)
                            .foregroundColor(Color("White"))
                    }
                }
            }
            .navigationTitle("References")
        }
    }
}

struct References_Previews: PreviewProvider {
    static var previews: some View {
        References(post: Post.MOCK_POSTS[3])
    }
}

//
//  ReportView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/11/2023.
//

import SwiftUI

struct ReportView: View {
    @ObservedObject var viewModel = ReportViewModel()
    @Environment(\.dismiss) var dismiss
    var post: Post
    
    var body: some View {
        NavigationStack{
            VStack{
                Text("What's wrong with this post ?")
                    .padding(.vertical)
                
                 Spacer()
                
                TextField("Problem", text: $viewModel.report, axis: .vertical)
                    .font(.system(size: 14))
                    .padding(.horizontal)
                Divider()
                
                Spacer()
                
                Button {
                    viewModel.reportPost(post: post)
                    viewModel.report = ""
                    dismiss()
                } label: {
                    Text("Send")
                        .fontWeight(.semibold)
                        .frame(width: 180, height: 60)
                        .background(Color("Violet"))
                        .foregroundColor(.white)
                        .cornerRadius(30 )
                        .overlay(RoundedRectangle(cornerRadius: 30)
                            .stroke(.clear, lineWidth: 1))
                        .padding(.vertical)
                }
                .disabled(viewModel.report.isEmpty ? true : false)
                .opacity(viewModel.report.isEmpty ? 0.5 : 1)
            }
            .navigationTitle("Report")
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
    }
}

struct ReportView_Previews: PreviewProvider {
    static var previews: some View {
        ReportView(post: Post.MOCK_POSTS[4])
    }
}

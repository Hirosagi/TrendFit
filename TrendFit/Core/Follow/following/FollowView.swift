//
//  FollowView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 04/09/2023.
//

import SwiftUI

struct FollowView: View {
    @ObservedObject var viewModel = FollowViewModel()
    @State private var searchText = ""
    var body: some View {
        NavigationStack {
            ScrollView{
                LazyVStack(spacing: 10){
                    ForEach(viewModel.users) { user in
                        FollowingCell()
                    }
                }
                .padding(.top, 8)
                .searchable(text: $searchText, prompt: "Search...")
            }
            .navigationTitle("Followers")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct FollowView_Previews: PreviewProvider {
    static var previews: some View {
        FollowView()
    }
}

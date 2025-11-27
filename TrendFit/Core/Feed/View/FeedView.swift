//
//  FeedView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI
import Firebase

struct FeedView: View {
    @State private var selection = 1
    @ObservedObject var viewModel: FeedViewModel
    @ObservedObject var viewModel2: FeedViewModel2
    @State private var change = false
    
    private var user: User{
        return viewModel.user
    }
    
    init(user: User){
        self.viewModel = FeedViewModel(user: user)
        self.viewModel2 = FeedViewModel2(user: user)
    }
    var body: some View{
        NavigationView {
            ZStack{
                if selection == 1{
                    PlayerScrollView(user: user, viewModel: viewModel)
                        .edgesIgnoringSafeArea(.all)
                        .background(Color.black.edgesIgnoringSafeArea(.all))
                    //.frame(height: 700)
                        .background(Color.black.edgesIgnoringSafeArea(.all))
                }else{
                    PlayerScrollView2(user: user, viewModel: viewModel2)
                        .edgesIgnoringSafeArea(.all)
                        .background(Color.black.edgesIgnoringSafeArea(.all))
                    //.frame(height: 700)
                        .background(Color.black.edgesIgnoringSafeArea(.all))
                }
                VStack {
                    
                    ZStack {
                        SegmentedControl2(selection: $selection)
                        HStack{
                            NavigationLink(destination: SearchView(user: user)
                                .navigationBarBackButtonHidden(true)){
                                    Image(systemName: "magnifyingglass")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 35, height: 35)
                                        .colorMultiply(Color.white)
                                        .foregroundColor(.white)
                                }
                                .offset(x: 160, y: -10)
                        }
                    }
                    Spacer()
                }
            }
        }
    }
}
    
struct FeedView_Previews: PreviewProvider, Codable,  Hashable{
    static var previews: some View {
        FeedView(user: User.MOCK_USERS[2])
            .edgesIgnoringSafeArea(.all)
    }
}

struct PlayerScrollView: UIViewRepresentable{
    var user: User
    var viewModel: FeedViewModel
    
    func makeUIView(context: Context) -> UIScrollView {
        let view = UIScrollView()
        let childView = UIHostingController(rootView: FeedViewContent(viewModel: viewModel))
        childView.view.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.count?.postCount ?? 0))
        
        view.contentSize = CGSize(width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.count?.postCount ?? 0))
        
        view.addSubview(childView.view)
        view.showsVerticalScrollIndicator = false
        view.showsHorizontalScrollIndicator = false
        
        view.contentInsetAdjustmentBehavior = .never
        view.isPagingEnabled = true
        
        return view
    }
    
    func updateUIView(_ uiView: UIScrollView, context: Context) {
        uiView.contentSize = CGSize(width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.count?.postCount ?? 0))
        
        for i in 0 ..< uiView.subviews.count{
            uiView.subviews[i].frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.count?.postCount ?? 0))
        }
        

    }
    
    struct FeedViewContent: View {
        @StateObject var viewModel: FeedViewModel
        var body: some View {
            VStack {
                VStack(spacing: 0) {
                    ForEach(viewModel.post) {post in
                        FeedCell(post: post)
                            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                            .offset(y:20)
                    }
                }
            }
            .onAppear{
                Task{
                    try await viewModel.fetchPost()
                }
                viewModel.fetchPostCount()
            }
        }
    }
}


struct PlayerScrollView2: UIViewRepresentable{
    var user: User
    var viewModel: FeedViewModel2
    func makeUIView(context: Context) -> UIScrollView {
        let view = UIScrollView()
        let childView = UIHostingController(rootView: FeedViewContent(viewModel: viewModel))
        
        childView.view.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.countF?.postCount ?? 0))
        
        view.contentSize = CGSize(width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.countF?.postCount ?? 0))
        
        view.addSubview(childView.view)
        view.showsVerticalScrollIndicator = false
        view.showsHorizontalScrollIndicator = false
        
        view.contentInsetAdjustmentBehavior = .never
        view.isPagingEnabled = true
        
        return view
    }
    
    func updateUIView(_ uiView: UIScrollView, context: Context) {
        uiView.contentSize = CGSize(width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.countF?.postCount ?? 0))
        
        for i in 0 ..< uiView.subviews.count{
            uiView.subviews[i].frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height) * CGFloat(user.countF?.postCount ?? 0))
        }
    }
    
    struct FeedViewContent: View {
        @StateObject var viewModel: FeedViewModel2

        var body: some View {
            VStack {
                VStack(spacing: 0) {
                    ForEach(viewModel.posts) {post in
                        FeedCell(post: post)
                            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                            .offset(y:20)
                    }
                }
            }
        }
    }
}


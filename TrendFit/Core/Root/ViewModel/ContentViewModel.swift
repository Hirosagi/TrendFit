//
//  ContentViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 27/08/2023.
//

import Foundation
import Firebase
import Combine

@MainActor
class ContentViewModel: ObservableObject{
    
    private let service = AuthService.shared
    private var cancellables = Set<AnyCancellable>()
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentUser: User?
    
    init(){
        setupSubscribers()
    }
    
    @MainActor
    func setupSubscribers(){
        service.$userSession.sink{ [weak self] userSession in
            self?.userSession = userSession
        }
        .store(in: &cancellables)
        
        UserService.shared.$currentUser.sink{ [weak self] currentUser in
            self?.currentUser = currentUser
        }
        .store(in: &cancellables)
    }
}

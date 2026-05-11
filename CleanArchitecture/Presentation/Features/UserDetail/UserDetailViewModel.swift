//
//  UserDetailViewModel.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

@MainActor
@Observable
class UserDetailViewModel {
    var state: UserDetailViewState = .idle
    private let userId: Int
    private let fetchUserDetailUseCase: FetchUserDetailUseCase
    
    init(userId: Int, fetchUserDetailUseCase: FetchUserDetailUseCase) {
        self.userId = userId
        self.fetchUserDetailUseCase = fetchUserDetailUseCase
    }
    
    
    func fetchUserDetail() async {
        guard case .idle = state else { return }
        state = .loading
        
        do {
            let user = try await fetchUserDetailUseCase.execute(id: userId)
            state = .loaded(user)
        }catch {
            state = .failed(error.localizedDescription)
        }
    }
}


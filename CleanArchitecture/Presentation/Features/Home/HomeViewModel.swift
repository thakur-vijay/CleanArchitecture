//
//  HomeViewModel.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

@MainActor
@Observable
class HomeViewModel {
    var state: HomeViewState = .idle
    
    private let fetchUsersCase: FetchUsersUseCase
    
    init(fetchUsersCase: FetchUsersUseCase) {
        self.fetchUsersCase = fetchUsersCase
    }
    
    func fetchUsers()async {
        guard case .idle = state else { return }
        state = .loading
        do {
            let users = try await fetchUsersCase.execute()
            state = .loaded(users)
        }catch {
            state = .failed(error.localizedDescription)
        }
    }
}

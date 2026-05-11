//
//  FetchUserDetailUseCase.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

final class FetchUserDetailUseCase {
    private let userDetailRepository: UserDetailRepository
    
    init(userDetailRepository: UserDetailRepository) {
        self.userDetailRepository = userDetailRepository
    }
    
    func execute(id: Int)async throws->User {
        return try await userDetailRepository.fetchUserDetail(id: id)
    }
}

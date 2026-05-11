//
//  UserRemoteDataSourceImpl.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

class UserRemoteDataSourceImpl: UserRemoteDataSource {
    private let networkService: NetworkService
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func fetchUsers() async throws -> [UserDTO] {
        try await networkService.request(UserEndpoint.fetchUsers(), type: [UserDTO].self)
    }
    
    
}

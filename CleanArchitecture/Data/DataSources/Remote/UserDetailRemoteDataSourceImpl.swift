//
//  UserDetailRemoteDataSourceImpl.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

final class UserDetailRemoteDataSourceImpl: UserDetailRemoteDataSource {
    private let networkService: NetworkService
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func fetchUserDetail(id: Int) async throws -> UserDTO {
        return try await networkService.request(UserDetailEndpoint.fetchUserDetail(id: id), type: UserDTO.self)
    }
}

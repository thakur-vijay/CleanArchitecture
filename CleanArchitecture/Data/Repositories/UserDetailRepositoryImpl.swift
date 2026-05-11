//
//  UserDetailRepositoryImpl.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

final class UserDetailRepositoryImpl: UserDetailRepository {
    private let remoteDataSource: UserDetailRemoteDataSource
    init(remoteDataSource: UserDetailRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchUserDetail(id: Int) async throws -> User {
        let user = try await remoteDataSource.fetchUserDetail(id: id)
        return user.toDomain()
    }
}

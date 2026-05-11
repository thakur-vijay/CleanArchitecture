//
//  UserRemoteDataSource.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

protocol UserRemoteDataSource {
    func fetchUsers()async throws ->[UserDTO]
}

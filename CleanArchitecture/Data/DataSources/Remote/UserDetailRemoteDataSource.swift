//
//  UserDetailRemoteDataSource.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

protocol UserDetailRemoteDataSource {
    func fetchUserDetail(id: Int)async throws ->UserDTO
}

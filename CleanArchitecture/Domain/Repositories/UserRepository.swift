//
//  UserRepository.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

protocol UserRepository {
    func fetchUsers() async throws -> [User]
}

//
//  UserEndpoint.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

enum UserEndpoint {
    static func fetchUsers()->Endpoint {
        Endpoint(path: "/users", method: .get)
    }
}

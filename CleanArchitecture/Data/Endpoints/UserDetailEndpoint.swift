//
//  UserDetailEndpoint.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

enum UserDetailEndpoint {
    static func fetchUserDetail(id: Int)->Endpoint {
        Endpoint(path: "/users/\(id)", method: .get)
    }
}

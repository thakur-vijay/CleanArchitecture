//
//  UserDTO.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

struct UserDTO: Decodable {
    let id: Int
    let name: String
    let email: String
}

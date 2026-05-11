//
//  UserMapper.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

extension UserDTO {
    func toDomain()->User {
        .init(id: id, name: name, email: email)
    }
}

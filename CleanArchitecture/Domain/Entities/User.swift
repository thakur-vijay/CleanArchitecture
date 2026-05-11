//
//  User.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

struct User: Identifiable, Codable, Equatable{
    let id: Int
    let name: String
    let email: String
}

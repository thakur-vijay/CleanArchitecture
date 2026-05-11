//
//  NetworkError.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

enum NetworkError: Error {
    case invalidUrl
    case dataNotFound
    case serverError
    case decodingError
}

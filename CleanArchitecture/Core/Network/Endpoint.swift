//
//  Endpoint.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

struct Endpoint{
    let path: String
    let method: HttpMethod
    let queryItems: [URLQueryItem]?
    let body: Data?
    let headers: [String: String]?
    
    init(
        path: String,
        method: HttpMethod,
        queryItems: [URLQueryItem]? = nil,
        body: Data? = nil,
        headers: [String : String]? = nil
    ) {
        self.path = path
        self.method = method
        self.queryItems = queryItems
        self.body = body
        self.headers = headers
    }
}

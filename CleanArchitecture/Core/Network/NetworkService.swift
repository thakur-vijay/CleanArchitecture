//
//  NetworkService.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

protocol NetworkService{
    nonisolated func request<T: Decodable>(_ endpoint: Endpoint, type: T.Type)async throws->T}

class NetworkServiceImpl: NetworkService {
    private let baseURL = "https://jsonplaceholder.typicode.com"
    nonisolated func request<T: Decodable>(_ endpoint: Endpoint, type: T.Type) async throws -> T{
        guard let url = URL(string: baseURL + endpoint.path) else {
            throw NetworkError.invalidUrl
        }
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        if let body = endpoint.body {
            request.httpBody = body
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(T.self, from: data)
    }
}

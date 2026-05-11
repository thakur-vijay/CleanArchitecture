//
//  AppDIContainer.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

final class AppDIContainer {
    let appRouter: AppRouter = .init()
    let networkService: NetworkService
    
    init() {
        self.networkService = NetworkServiceImpl()
    }
    
    func makeHomeDIContainer()->HomeDIContainer {
        HomeDIContainer(networkService: networkService)
    }
}

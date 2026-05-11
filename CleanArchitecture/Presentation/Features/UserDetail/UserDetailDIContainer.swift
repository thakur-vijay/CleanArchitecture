//
//  UserDetailDIContainer.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

final class UserDetailDIContainer {
    private let networkService: NetworkService
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func makeUserDetailView(userId: Int)-> UserDetailView {
        let remoteDataSource = UserDetailRemoteDataSourceImpl(networkService: networkService)
        let repository = UserDetailRepositoryImpl(remoteDataSource: remoteDataSource)
        let useCase = FetchUserDetailUseCase(userDetailRepository: repository)
        let viewModel = UserDetailViewModel(userId: userId, fetchUserDetailUseCase: useCase)
        return UserDetailView(viewModel: viewModel)
    }
    
}

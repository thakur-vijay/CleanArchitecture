//
//  HomeDIContainer.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import SwiftUI

final class HomeDIContainer {
    private let networkService: NetworkService
    let router = HomeRouter()
    
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func makeHomeView()-> HomeView {
        let remoteDataSource = UserRemoteDataSourceImpl(networkService: networkService)
        let repository = UserRepositoryImpl(remoteDataSource: remoteDataSource)
        let useCase = FetchUsersUseCase(repository: repository)
        let viewModel = HomeViewModel(fetchUsersCase: useCase)
        return HomeView(viewModel: viewModel, router: router, diContainer: self)
    }
    
    @ViewBuilder
    func makeDestination(for route: HomeRoute) -> some View {
        switch route {
        case .userDetail(let id):
            UserDetailDIContainer(
                networkService: networkService
            )
            .makeUserDetailView(userId: id)
        }
    }
    
    @ViewBuilder
    func makeSheet(for sheet: HomeSheet) -> some View {
        switch sheet {
        case .userInfo(let id):
            VStack(spacing: 16) {

                Text("User Info")

                Text("User ID: \(id)")
            }
            .padding()
        }
    }
    
    @ViewBuilder
    func makeFullScreenCover(for fullScreenCover: HomeFullScreenCover)-> some View {
        switch fullScreenCover {
        case .userInfo(let id):
            VStack(spacing: 16) {
                Text("User Preview")
                    .font(.title)
                
                Text("User ID: \(id)")
                
                Button("Close") {[weak self] in 
                    self?.router.dismissFullScreenCover()
                }
            }
            .padding()
        }
    }
}

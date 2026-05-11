//
//  HomeView.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel: HomeViewModel
    @State private var router: HomeRouter
    private let diContainer: HomeDIContainer
    init(viewModel: HomeViewModel, router: HomeRouter, diContainer: HomeDIContainer) {
        _viewModel = State(wrappedValue: viewModel)
        _router = State(wrappedValue: router)
        self.diContainer = diContainer
    }
    
    var body: some View {
        NavigationStack(path: $router.path) {
            content
                .navigationTitle("Home")
                .navigationDestination(for: HomeRoute.self) { route in
                    diContainer.makeDestination(for: route)
                }
                .sheet(item: $router.activeSheet) { sheet in
                    diContainer.makeSheet(for: sheet)
                }
                .fullScreenCover(item: $router.activeFullScreenCover) { fullScreenCover in
                    diContainer.makeFullScreenCover(for: fullScreenCover)
                }
        }
        .task {
            print("called")
            await viewModel.fetchUsers()
        }
    }
    
    @ViewBuilder
    private var content: some View {

        switch viewModel.state {

        case .idle:
            EmptyView()

        case .loading:
            ProgressView()

        case .loaded(let users):

            ScrollView {
                LazyVStack(alignment: .leading, spacing: 20){
                    ForEach(users) { user in
                        VStack(alignment: .leading, spacing: 4) {
                            Button {
                                router.navigate(to: .userDetail(id: user.id))
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(user.name)
                                        .font(.headline)

                                    Text(user.email)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }

                            Button("Show Info Sheet") {
                                router.present(sheet: .userInfo(id: user.id))
                            }
                            Button("Show Info Cover") {
                                router.present(fullScreenCover: .userInfo(id: user.id))
                            }
                        }
                    }
                }.padding()
            }

        case .failed(let message):

            Text(message)
        }
    }
}

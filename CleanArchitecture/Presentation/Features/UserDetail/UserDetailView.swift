//
//  UserDetailView.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import SwiftUI

struct UserDetailView: View {

    @State private var viewModel: UserDetailViewModel

    init(viewModel: UserDetailViewModel) {
        _viewModel = State(wrappedValue: viewModel)
    }

    var body: some View {
        content
            .navigationTitle("User Detail")
            .task {
                await viewModel.fetchUserDetail()
            }
    }

    @ViewBuilder
    private var content: some View {

        switch viewModel.state {

        case .idle:
            EmptyView()

        case .loading:
            ProgressView()

        case .loaded(let user):

            VStack(alignment: .leading, spacing: 12) {

                Text(user.name)
                    .font(.title2.bold())

                Text(user.email)
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .padding()

        case .failed(let message):

            Text(message)
        }
    }
}

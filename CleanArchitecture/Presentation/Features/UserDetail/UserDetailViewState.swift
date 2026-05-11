//
//  UserDetailViewState.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import Foundation

enum UserDetailViewState {
    case idle
    case loading
    case loaded(User)
    case failed(String)
}

//
//  HomeSheet.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 11/05/26.
//

import Foundation

enum HomeSheet: Identifiable {
    case userInfo(id: Int)
    
    var id: String {
        switch self {
        case .userInfo(let id):
            return "userInfo_\(id)"
        }
    }
}

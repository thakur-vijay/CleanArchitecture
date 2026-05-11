//
//  AppRouters.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 11/05/26.
//

import Foundation

@MainActor
@Observable
final class AppRouter {
    var selectedTab: AppTab = .home
    
    func switchTab(to tab: AppTab){
        selectedTab = tab
    }
}

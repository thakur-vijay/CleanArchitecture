//
//  HomeRoute.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import SwiftUI

@MainActor
@Observable
final class HomeRouter {
    var path = NavigationPath()
    var activeSheet: HomeSheet?
    var activeFullScreenCover: HomeFullScreenCover?
    
    func navigate(to route: HomeRoute){
        path.append(route)
    }
    
    func goBack(){
        path.removeLast()
    }
    
    func reset(){
        path.removeLast(path.count)
    }
    
    func present(sheet: HomeSheet) {
        activeSheet = sheet
    }

    func dismissSheet() {
        activeSheet = nil
    }
    
    func present(fullScreenCover: HomeFullScreenCover) {
        activeFullScreenCover = fullScreenCover
    }

    func dismissFullScreenCover() {
        activeFullScreenCover = nil
    }
}

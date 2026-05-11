//
//  CleanArchitectureApp.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 10/05/26.
//

import SwiftUI

@main
struct CleanArchitectureApp: App {
    private let appDiContainer = AppDIContainer()
    var body: some Scene {
        WindowGroup {
            MainTabView(appDIContainer: appDiContainer)
        }
    }
}

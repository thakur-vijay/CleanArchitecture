//
//  MainTabView.swift
//  CleanArchitecture
//
//  Created by Vijay Thakur on 11/05/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var appRouter: AppRouter
    private let appDIContainer: AppDIContainer
    private let homeDIContainer: HomeDIContainer
    init(appDIContainer: AppDIContainer) {
        self.appDIContainer = appDIContainer
        self.homeDIContainer = appDIContainer.makeHomeDIContainer()
        _appRouter = State(wrappedValue: appDIContainer.appRouter)
    }
    var body: some View {
        TabView(selection: $appRouter.selectedTab) {
            homeDIContainer
                .makeHomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(AppTab.home)
            
            Text("Profile")
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(AppTab.profile)
            
            Text("Settings")
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(AppTab.settings)
        }
    }
}

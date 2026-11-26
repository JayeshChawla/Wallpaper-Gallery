//
//  RootView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct RootView: View {
    @State private var appViewModel = AppViewModel()

    var body: some View {
        ZStack {
            currentScreen
                .transition(.opacity)
        }
        .animation(.easeInOut(duration: Constants.transitionDuration), value: appViewModel.route)
        .environment(appViewModel)
        .task {
            await appViewModel.start()
        }
    }

    @ViewBuilder
    private var currentScreen: some View {
        switch appViewModel.route {
        case .splash:
            SplashScreen()
        case .login:
            LoginScreen()
        case .gallery:
            GalleryScreen()
        }
    }
}

private enum Constants {
    static let transitionDuration: Double = 0.35
}

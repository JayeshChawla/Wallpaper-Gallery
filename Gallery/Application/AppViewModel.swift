//
//  AppViewModel.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation
import Observation

@Observable
final class AppViewModel {
    private(set) var route: AppRoute = .splash
    private(set) var currentUser: AuthUser?

    @ObservationIgnored private let authService: AuthServiceProtocol = GoogleSignInManager.shared
    @ObservationIgnored private var hasStarted = false

    func start() async {
        guard !hasStarted else { return }
        hasStarted = true

        try? await Task.sleep(for: .seconds(Constants.minimumSplashDuration))

        guard authService.hasPreviousSignIn else {
            route = .login
            return
        }

        currentUser = authService.currentUser
        route = .gallery
        await refreshSession()
    }

    func didSignIn() {
        currentUser = authService.currentUser
        route = .gallery
    }

    func signOut() {
        authService.signOut()
        currentUser = nil
        route = .login
    }

    private func refreshSession() async {
        do {
            currentUser = try await authService.restorePreviousSignIn()
        } catch AuthError.noPreviousSignIn {
            currentUser = nil
            route = .login
        } catch {
            print(error.localizedDescription)
        }
    }
}

private enum Constants {
    static let minimumSplashDuration: Double = 1.2
}

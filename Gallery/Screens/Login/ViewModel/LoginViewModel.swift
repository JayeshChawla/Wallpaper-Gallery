//
//  LoginViewModel.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation
import Observation

@Observable
final class LoginViewModel {
    private(set) var isSigningIn = false
    var errorMessage: String?

    @ObservationIgnored private let authService: AuthServiceProtocol = GoogleSignInManager.shared

    @discardableResult
    func signIn() async -> Bool {
        guard !isSigningIn else { return false }
        isSigningIn = true
        defer { isSigningIn = false }

        do {
            _ = try await authService.signIn()
            return true
        } catch {
            errorMessage = error.localizedDescription
        }
        return false
    }

    func dismissError() {
        errorMessage = nil
    }
}

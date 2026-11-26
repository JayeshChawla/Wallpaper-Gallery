//
//  GoogleSignInManager.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import GoogleSignIn
import UIKit

final class GoogleSignInManager: AuthServiceProtocol {
    static let shared = GoogleSignInManager()

    private let signInClient: GIDSignIn
    private let userDefaultsManager: UserDefaultsManager

    init(
        signInClient: GIDSignIn = .sharedInstance,
        userDefaultsManager: UserDefaultsManager = .shared
    ) {
        self.signInClient = signInClient
        self.userDefaultsManager = userDefaultsManager
    }

    var hasPreviousSignIn: Bool {
        signInClient.hasPreviousSignIn()
    }

    var currentUser: AuthUser? {
        signInClient.currentUser.flatMap { try? makeUser(from: $0) } ?? userDefaultsManager.savedUser
    }

    func signIn() async throws -> AuthUser {
        guard let presenter = UIApplication.shared.topViewController else {
            throw AuthError.noPresentingScreen
        }

        do {
            let result = try await signInClient.signIn(withPresenting: presenter)
            return try saveUser(from: result.user)
        } catch {
            throw mapError(error)
        }
    }

    func restorePreviousSignIn() async throws -> AuthUser {
        do {
            let user = try await signInClient.restorePreviousSignIn()
            return try saveUser(from: user)
        } catch {
            throw mapError(error)
        }
    }

    func signOut() {
        signInClient.signOut()
        userDefaultsManager.savedUser = nil
    }

    func disconnect() async throws {
        do {
            try await signInClient.disconnect()
            userDefaultsManager.savedUser = nil
        } catch {
            throw mapError(error)
        }
    }

    @discardableResult
    func handle(_ url: URL) -> Bool {
        signInClient.handle(url)
    }

    private func saveUser(from googleUser: GIDGoogleUser) throws -> AuthUser {
        let user = try makeUser(from: googleUser)
        userDefaultsManager.savedUser = user
        return user
    }

    private func makeUser(from googleUser: GIDGoogleUser) throws -> AuthUser {
        guard let userID = googleUser.userID, let profile = googleUser.profile else {
            throw AuthError.missingProfile
        }

        let imageURL = profile.hasImage
            ? profile.imageURL(withDimension: Constants.profileImageDimension)
            : nil

        return AuthUser(
            id: userID,
            name: profile.name,
            email: profile.email,
            profileImageURL: imageURL
        )
    }

    private func mapError(_ error: Error) -> AuthError {
        if let authError = error as? AuthError {
            return authError
        }

        switch (error as? GIDSignInError)?.code {
        case .canceled:
            return .cancelled
        case .hasNoAuthInKeychain:
            return .noPreviousSignIn
        default:
            return .underlying(error)
        }
    }
}

private enum Constants {
    static let profileImageDimension: UInt = 320
}

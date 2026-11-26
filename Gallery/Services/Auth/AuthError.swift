//
//  AuthError.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

enum AuthError: LocalizedError {
    case cancelled
    case noPresentingScreen
    case noPreviousSignIn
    case missingProfile
    case underlying(Error)

    var errorDescription: String? {
        switch self {
        case .cancelled:
            return "Sign-in was cancelled."
        case .noPresentingScreen:
            return "Couldn't open Google sign-in. Please try again."
        case .noPreviousSignIn:
            return "You're not signed in."
        case .missingProfile:
            return "Couldn't read your Google profile. Please try again."
        case .underlying(let error):
            return error.localizedDescription
        }
    }
}

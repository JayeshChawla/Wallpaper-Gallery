//
//  AuthServiceProtocol.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

protocol AuthServiceProtocol {
    var hasPreviousSignIn: Bool { get }
    var currentUser: AuthUser? { get }
    
    func signIn() async throws -> AuthUser
    func restorePreviousSignIn() async throws -> AuthUser
    func signOut()
    func disconnect() async throws
    
    @discardableResult
    func handle(_ url: URL) -> Bool
}

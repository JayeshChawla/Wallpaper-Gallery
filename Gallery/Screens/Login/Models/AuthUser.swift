//
//  AuthUser.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

struct AuthUser: Codable, Equatable {
    let id: String
    let name: String
    let email: String
    let profileImageURL: URL?
}

extension AuthUser {
    /// Up to two initials from the name, e.g. "Abhi Sharma" → "AS".
    var initials: String {
        name
            .split(separator: Constants.nameSeparator)
            .prefix(Constants.maxInitials)
            .compactMap(\.first)
            .map(String.init)
            .joined()
            .uppercased()
    }
}

private enum Constants {
    static let nameSeparator: Character = " "
    static let maxInitials = 2
}

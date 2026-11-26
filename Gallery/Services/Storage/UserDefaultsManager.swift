//
//  UserDefaultsManager.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

final class UserDefaultsManager {
    static let shared = UserDefaultsManager()

    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var savedUser: AuthUser? {
        get {
            guard let data = defaults.data(forKey: Keys.savedUser) else { return nil }
            return try? decoder.decode(AuthUser.self, from: data)
        }
        set {
            guard let newValue, let data = try? encoder.encode(newValue) else {
                defaults.removeObject(forKey: Keys.savedUser)
                return
            }
            defaults.set(data, forKey: Keys.savedUser)
        }
    }
}

private enum Keys {
    static let savedUser = "saved_user"
}

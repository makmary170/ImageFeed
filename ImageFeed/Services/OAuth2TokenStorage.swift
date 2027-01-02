//
//  OAuth2TokenStorage.swift
//  ImageFeed
//
//  Created by Maria Makarova on 01.01.2027.
//

import UIKit

final class OAuth2TokenStorage {

    // MARK: - Private constants

    private let storage: UserDefaults = .standard


    // MARK: - Enums

    private enum Keys: String {
        case token
    }

    // MARK: - Static properties

    static let shared = OAuth2TokenStorage()

    // MARK: - Initializers

    private init () {}

    // MARK: - Attributes

   var token: String {

        get {
            storage.string(forKey: Keys.token.rawValue) ?? ""
        }

        set {
            storage.setValue(newValue, forKey: Keys.token.rawValue)
        }
    }

    // MARK: - Public Methods

    func store( _ bearerToken: String) {
        OAuth2TokenStorage.shared.token = bearerToken
    }
}

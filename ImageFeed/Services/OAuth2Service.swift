//
//  OAuth2Service.swift
//  ImageFeed
//
//  Created by Maria Makarova on 30.12.2026.
//

import UIKit

final class OAuth2Service {

    // MARK: - Static properties

    static let shared = OAuth2Service()

    // MARK: - Initializers

    private init() {

    }

    //    private func setDelegate() {
    //        let vc = AuthViewController()
    //        vc.delegate = self
    //    }


    // MARK: - Private methods

    private func makeBearerTokenRequest(code: String) -> URLRequest? {
        let resourceUrl = "https://unsplash.com/oauth/token"

        guard var urlComponents = URLComponents(string: resourceUrl)
                else { fatalError("Bad url!") }

        urlComponents.queryItems = [
            URLQueryItem(name: "client_id", value: Constants.accessKey),
            URLQueryItem(name: "client_secret", value: Constants.secretKey),
            URLQueryItem(name: "redirect_uri", value: Constants.redirectURI),
            URLQueryItem(name:"code", value: code),
            URLQueryItem(name: "grant_type", value: "authorization_code"),
        ]

        guard let requestUrl = urlComponents.url
        else { fatalError("Could't construct request url!") }

        var request = URLRequest(url: requestUrl)
        request.httpMethod = "POST"

        return request
    }
}

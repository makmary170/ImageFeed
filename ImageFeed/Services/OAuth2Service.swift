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

    private init() {}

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

    private func fetchOAuthToken(code: String, completion: @escaping (Result<OAuthTokenResponseBody, Error>) -> Void ) {
        guard let request = makeBearerTokenRequest(code: code)
        else { fatalError("We have not request") }


        let task = URLSession.shared.data(for: request, completion: { result in
            switch result {
            case .success(let data):
                do {
                    let bearerToken = try JSONDecoder().decode(OAuthTokenResponseBody.self, from: data)
                    completion(.success(bearerToken))
                } catch {
                    completion(.failure(NetworkError.invalidRequest))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        })
    }
}

//
//  OAuthTokenResponseBody.swift
//  ImageFeed
//
//  Created by Maria Makarova on 31.12.2026.
//

struct OAuthTokenResponseBody: Decodable {
    var access_token: String
    var token_type: String
    var scope: String
    var created_at: String
}

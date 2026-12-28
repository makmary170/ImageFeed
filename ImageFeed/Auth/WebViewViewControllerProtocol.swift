//
//  WebViewViewControllerDelegate.swift
//  ImageFeed
//
//  Created by Maria Makarova on 28.12.2026.
//

import Foundation

// MARK: - WebViewViewControllerDelegate

protocol WebViewViewControllerDelegate: AnyObject {

    func webViewViewController(_ vc: WebViewViewController, didAuthenticateWithCode code: String)

    func webViewViewControllerDidCancel(_ vc: WebViewViewController)
}

//
//  WebViewViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 26.12.2026.
//

import UIKit
import WebKit

final class WebViewViewController: UIViewController {

    // MARK: - Private Properties

    private lazy var webView: WKWebView =  {
        let webView = WKWebView()
        webView.backgroundColor = .ypWhiteIOS
        return webView
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }

    // MARK: - Private Methods

    private func setUpUI() {
        view.addSubview(webView)

        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.leftAnchor.constraint(equalTo: view.leftAnchor),
            webView.rightAnchor.constraint(equalTo: view.rightAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

    }
}


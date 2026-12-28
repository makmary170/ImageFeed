//
//  AuthViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 26.12.2026.
//

import UIKit

final class AuthViewController: UIViewController {

    // MARK: - Constants

    enum AuthViewConstants {
        static let showWebViewSegueIdentifier = "ShowWebView"
    }

    // MARK: - IBOutlets

    @IBOutlet private weak var loginButton: UIButton!

    // MARK: - Private properties

    private lazy var authScreenImageView: UIImageView = {
        let authScreenImage = UIImage(named: "AuthScreen")
        let authScreenImageView = UIImageView(image: authScreenImage)
        authScreenImageView.translatesAutoresizingMaskIntoConstraints = false
        return authScreenImageView
    }()

    private lazy var loginButtonView: UIButton = {
        self.loginButton.layer.cornerRadius = 16
        self.loginButton.backgroundColor = .ypWhiteIOS
        self.loginButton.setTitle("Войти", for: .normal)
        self.loginButton.translatesAutoresizingMaskIntoConstraints = false
        return loginButton
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }

    // MARK: - Public Methods

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == AuthViewConstants.showWebViewSegueIdentifier {
            guard let viewController = segue.destination as? WebViewViewController
                    else {
                assertionFailure("Invalid segue destination")
                return
            }

            viewController.delegate = self

        } else {
            super.prepare(for: segue, sender: sender)
        }
    }

    // MARK: - Private methods

    private func configureBackButton() {

        let navBackImage = UIImage(named: "nav_back_button")
        navigationController?.navigationBar.backIndicatorImage = navBackImage
        navigationController?.navigationBar.backIndicatorTransitionMaskImage = navBackImage
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationItem.backBarButtonItem?.tintColor = .ypBlackIOS
    }

    private func setUpUI() {
        configureBackButton()

        view.backgroundColor = .ypBlackIOS
        view.addSubview(authScreenImageView)
        view.addSubview(loginButtonView)

        NSLayoutConstraint.activate([
            authScreenImageView.centerXAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerXAnchor),
            authScreenImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 236),
            authScreenImageView.widthAnchor.constraint(equalToConstant: 60),
            authScreenImageView.heightAnchor.constraint(equalTo: authScreenImageView.widthAnchor),

            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButtonView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            loginButtonView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -90),
        ])
    }
}

// MARK: - WebViewViewControllerDelegate

extension AuthViewController: WebViewViewControllerDelegate{

    func webViewViewController(_ vc: WebViewViewController, didAuthenticateWithCode code: String) {

    // TODO: will be later
    }

    func webViewViewControllerDidCancel(_ vc: WebViewViewController) {
        vc.dismiss(animated: true)
    }
}

// MARK: - Preview

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)

    return storyboard.instantiateViewController(
        withIdentifier: "AuthViewController"
    )
}

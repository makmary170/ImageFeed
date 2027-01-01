//
//  AuthViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 26.12.2026.
//

import UIKit

final class AuthViewController: UIViewController {

    // MARK: - IBOutlets

    @IBOutlet private weak var loginButton: UIButton!

    // MARK: - Private properties

    private let oauth2Service = OAuth2Service.shared

    private let oauth2TokenStorage = OAuth2TokenStorage.shared

    weak var delegate: OAuth2Service?

    private lazy var authScreenImageView: UIImageView = {
        let authScreenImage = UIImage(named: "AuthScreen")
        let authScreenImageView = UIImageView(image: authScreenImage)
        authScreenImageView.translatesAutoresizingMaskIntoConstraints = false
        return authScreenImageView
    }()

    private lazy var loginButtonView: UIButton = {
        loginButton.layer.cornerRadius = 16
        loginButton.backgroundColor = .ypWhiteIOS
        loginButton.setTitle("Войти", for: .normal)
        loginButton.translatesAutoresizingMaskIntoConstraints = false
        loginButton.addTarget(self, action: #selector(didTapLoginButton), for: .touchUpInside)
        return loginButton
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }

    // MARK: - Private methods

    @objc private func didTapLoginButton() {
        let vc = WebViewViewController()
        vc.delegate = self
        navigationController?.pushViewController(vc, animated: true)
    }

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
        oauth2Service.fetchOAuthToken(code: code, completion: {
            [weak self] result in

            guard let self else { return }
            switch result {
            case .success(let bearerToken):
                oauth2TokenStorage.token = bearerToken
                print(oauth2TokenStorage.token)
                print(UserDefaults.standard.string(forKey: "token") ?? "")
                print("Vot")

            case .failure(let error):
                print(error)
                print(NetworkError.invalidRequest)
            }
        })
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

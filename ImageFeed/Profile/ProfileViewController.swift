//
//  ProfileViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 12.12.2026.
//

import UIKit

final class ProfileViewController: UIViewController {

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpConstraints()
    }

    // MARK: - Private methods

    private func setUpConstraints() {

        let personImage = UIImage(named: "Photo")
        let photoPersonImageView = UIImageView(image: personImage)
        photoPersonImageView.translatesAutoresizingMaskIntoConstraints = false
        photoPersonImageView.widthAnchor.constraint(equalToConstant: 70).isActive = true
        photoPersonImageView.heightAnchor.constraint(equalToConstant: 70).isActive = true

        let personName = UILabel()
        setUpLabel(for: personName, text: "Екатерина Новикова", color: .ypWhiteIOS, fontName: "SF Pro Bold", fontSize: 23)

        let personNickName = UILabel()
        setUpLabel(for: personNickName, text: "@ekaterina_nov", color: .ypGrayIOS, fontName: "SF Pro Regular", fontSize: 13)

        let personMessage = UILabel()
        setUpLabel(for: personMessage, text: "Hello, world!", color: .ypWhiteIOS, fontName: "SF Pro Regular", fontSize: 13)

        let vStack = UIStackView(arrangedSubviews: [photoPersonImageView, personName, personNickName, personMessage])
        vStack.axis = .vertical
        vStack.alignment = .leading
        vStack.spacing = 8

        view.addSubview(vStack)

        vStack.translatesAutoresizingMaskIntoConstraints = false
        vStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16).isActive = true
        vStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32).isActive = true

        let exitButton = UIButton()
        let buttonImage = UIImage(named: "Exit")
        exitButton.setImage(buttonImage, for: .normal)

        exitButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(exitButton)

        exitButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16).isActive = true
        exitButton.centerYAnchor.constraint(equalTo: photoPersonImageView.centerYAnchor).isActive = true

    }

    private func setUpLabel(for label: UILabel, text: String, color: UIColor, fontName: String, fontSize: CGFloat) {

        label.text = text
        label.textColor = color
        label.font = UIFont(name: fontName, size: fontSize)
        label.translatesAutoresizingMaskIntoConstraints = false
    }
}

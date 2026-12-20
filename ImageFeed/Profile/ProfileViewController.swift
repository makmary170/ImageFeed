//
//  ProfileViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 12.12.2026.
//

import UIKit

final class ProfileViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        let personImage = UIImage(named: "Photo")
        let photoPersonImageView = UIImageView(image: personImage)
        photoPersonImageView.translatesAutoresizingMaskIntoConstraints = false
        photoPersonImageView.widthAnchor.constraint(equalToConstant: 70).isActive = true
        photoPersonImageView.heightAnchor.constraint(equalToConstant: 70).isActive = true

        let personName = UILabel()
        personName.text = "Екатерина Новикова"
        personName.textColor = .ypWhiteIOS
        personName.font = UIFont(name: "SF Pro Bold", size: 23)
        personName.translatesAutoresizingMaskIntoConstraints = false

        let personNickName = UILabel()
        personNickName.text = "@ekaterina_nov"
        personNickName.textColor = .ypGrayIOS
        personNickName.font = UIFont(name: "SF Pro Regular", size: 13)
        personNickName.translatesAutoresizingMaskIntoConstraints = false

        let personMessage = UILabel()
        personMessage.text = "Hello, world!"
        personMessage.textColor = .ypWhiteIOS
        personMessage.font = UIFont(name: "SF Pro Regular", size: 13)
        personMessage.translatesAutoresizingMaskIntoConstraints = false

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
}

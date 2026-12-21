//
//  ProfileViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 12.12.2026.
//

import UIKit

final class ProfileViewController: UIViewController {

    // MARK: - Private properties

    private lazy var personPhotoImageView: UIImageView = {
        let personImage = UIImage(named: "Photo")
        let personImageView = UIImageView(image: personImage)
        personImageView.translatesAutoresizingMaskIntoConstraints = false
        return personImageView
    }()

    private lazy var vStackProfileView: UIStackView = {

        let personNameLabelView = textlabel(
            text: "Екатерина Новикова",
            color: .ypWhiteIOS,
            font: UIFont(name: "SF Pro Bold", size: 23)
        )
        let personNicknameLabelView = textlabel(
            text:  "@ekaterina_nov",
            color: .ypGrayIOS,
            font: UIFont(name: "SF Pro Regular", size: 13)
        )

        let personMessageLabelView = textlabel(
            text: "Hello, world!",
            color: .ypWhiteIOS,
            font: UIFont(name: "SF Pro Regular", size: 13)
        )

        let vStack = UIStackView(arrangedSubviews: [personPhotoImageView, personNameLabelView, personNicknameLabelView, personMessageLabelView])

        vStack.translatesAutoresizingMaskIntoConstraints  = false
        vStack.axis = .vertical
        vStack.alignment = .leading
        vStack.spacing = 8

        return vStack

    }()

    private lazy var exitButtonView: UIButton = {
        let exitButton = UIButton(type: .custom)
        let buttonImage = UIImage(named: "Exit")
        exitButton.setImage(buttonImage, for: .normal)
        exitButton.translatesAutoresizingMaskIntoConstraints = false
        return exitButton
    }()

    // MARK: - Private methods

    private func setUpUI() {
        view.backgroundColor = .ypBlackIOS
        view.addSubview(vStackProfileView)
        view.addSubview(exitButtonView)

        NSLayoutConstraint.activate([
            vStackProfileView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            vStackProfileView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),

            personPhotoImageView.widthAnchor.constraint(equalToConstant: 70),
            personPhotoImageView.heightAnchor.constraint(equalToConstant: 70),

            exitButtonView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            exitButtonView.centerYAnchor.constraint(equalTo: personPhotoImageView.centerYAnchor)
            ])
    }

    private func textlabel(text: String, color: UIColor, font: UIFont?) -> UILabel {
        let label = UILabel()
        label.text = text
        label.textColor = color
        label.font = font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
}

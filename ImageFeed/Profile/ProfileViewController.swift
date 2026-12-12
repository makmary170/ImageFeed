//
//  ProfileViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 12.12.2026.
//

import UIKit

final class ProfileViewController: UIViewController {

    // MARK: - IBOutlets

    @IBOutlet weak var photoPersonImageView: UIImageView!

    @IBOutlet weak var personName: UILabel!
    @IBOutlet weak var personNickName: UILabel!
    @IBOutlet weak var personMessage: UILabel!

    @IBOutlet weak var exitButton: UIButton!

    // MARK: - IBActions

    @IBAction func didTapExitButton() {
    }
}

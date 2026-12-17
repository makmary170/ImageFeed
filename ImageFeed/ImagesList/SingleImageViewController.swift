//
//  SingleImageViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 14.12.2026.
//

import UIKit

final class SingleImageViewController: UIViewController {

    // MARK: - Properties

    var image: UIImage?

    // MARK: - IBOutlets

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var scrollView: UIScrollView!

    // MARK: - IBActions

    @IBAction private func didTapBackButton() {
        dismiss(animated: true, completion: nil)
    }
    
    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        imageView.image = image
    }
}

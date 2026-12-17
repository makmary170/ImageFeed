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

        setupUI()
    }

    // MARK: - Private Methods

    private func setupUI() {
        scrollView.minimumZoomScale = 0.1
        scrollView.maximumZoomScale = 1.25

        guard let image else { return }

        imageView.image = image
        imageView.frame.size = image.size
    }
}

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }
}

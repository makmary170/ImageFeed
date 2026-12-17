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

        let scale = countScale()
        scrollView.setZoomScale(scale, animated: false)
        scrollView.layoutIfNeeded()

        let newContentSize = scrollView.contentSize
    }

    private func countScale() -> CGFloat {
        guard let image else { return 0 }

        let imageWidth = image.size.width
        let imageHeight  = image.size.height

        scrollView.layoutIfNeeded()

        let scrollViewWidth = scrollView.bounds.width
        let scrollViewHeight = scrollView.bounds.height

        let widthScale = scrollViewWidth / imageWidth
        let heightScale = scrollViewHeight / imageHeight

        let theoreticalScale = min(widthScale, heightScale)

        let minZoomScale = scrollView.minimumZoomScale
        let maxZoomScale = scrollView.maximumZoomScale

        return min(maxZoomScale, max(minZoomScale, theoreticalScale))
    }
}

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }
}


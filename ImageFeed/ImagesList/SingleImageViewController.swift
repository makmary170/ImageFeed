//
//  SingleImageViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 14.12.2026.
//

import UIKit

final class SingleImageViewController: UIViewController {

    // MARK: - Properties

    var image: UIImage? {
        didSet {
            guard isViewLoaded else { return }
            rescaleAndCenterImageInScrollView(image: setImage())
        }
    }

    // MARK: - IBOutlets

    @IBOutlet private weak var imageView: UIImageView!
    @IBOutlet private weak var scrollView: UIScrollView!

    // MARK: - IBActions

    @IBAction private func didTapBackButton() {
        dismiss(animated: true, completion: nil)
    }

    @IBAction private func didTapShareButton() {
        let shareVC: UIActivityViewController = UIActivityViewController(activityItems: [setImage()], applicationActivities: nil)

        present(shareVC, animated: true)
    }
    
    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }

    // MARK: - Private Methods

    private func setImage() -> UIImage {
        guard let image else { return UIImage() }
        imageView.image = image
        return image
    }

    private func setupUI() {
        scrollView.minimumZoomScale = 0.1
        scrollView.maximumZoomScale = 1.25

        imageView.frame.size = setImage().size
        rescaleAndCenterImageInScrollView(image: setImage())
    }

    private func rescaleAndCenterImageInScrollView(image: UIImage) {
        let minZoomScale = scrollView.minimumZoomScale
        let maxZoomScale = scrollView.maximumZoomScale

        view.layoutIfNeeded()

        let visibleRectSize = scrollView.bounds.size
        let imageSize = image.size

        let hScale = visibleRectSize.width / imageSize.width
        let vScale = visibleRectSize.height / imageSize.height
        let scale = min(maxZoomScale, max(minZoomScale, min(hScale, vScale)))

        scrollView.setZoomScale(scale, animated: false)
        scrollView.layoutIfNeeded()

        let newContentSize = scrollView.contentSize

        let x = (newContentSize.width - visibleRectSize.width) / 2
        let y = (newContentSize.height - visibleRectSize.height) / 2

        scrollView.setContentOffset(CGPoint(x: x, y: y), animated: false)
    }
}

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }
}


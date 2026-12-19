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


    private func countInsets() -> CGPoint {
        let scrollViewContent = scrollView.contentSize
        let visibleRectSize = scrollView.bounds.size

        let x = (scrollViewContent.width - visibleRectSize.width) / 2
        let y = (scrollViewContent.height - visibleRectSize.height) / 2
        return CGPoint(x: x, y: y)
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

        scrollView.setContentOffset(countInsets(), animated: false)
    }
}

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }

    func scrollViewDidEndZooming(_ scrollView: UIScrollView, with view: UIView?, atScale scale: CGFloat) {

        let hInset = countInsets().x
        let vInset = countInsets().y

        let positiveHInset = max(-hInset, 0) // если зумим, а потом уменьшаем, то 0
        let positiveVInset = max(-vInset, 0)

        let insets = UIEdgeInsets(top: positiveVInset, left: positiveHInset, bottom: positiveVInset, right: positiveHInset)

        scrollView.contentInset = insets
    }
}


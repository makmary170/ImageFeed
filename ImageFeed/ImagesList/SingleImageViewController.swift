//
//  SingleImageViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 14.12.2026.
//

import UIKit

final class SingleImageViewController: UIViewController {

    // MARK: - IBOutlets

    @IBOutlet private weak var imageView: UIImageView!
    @IBOutlet private weak var scrollView: UIScrollView!

    // MARK: - IBActions

    @IBAction private func didTapBackButton() {
        dismiss(animated: true, completion: nil)
    }

    @IBAction private func didTapShareButton() {
        guard let image else { return }
        let shareVC: UIActivityViewController = UIActivityViewController(activityItems: [image], applicationActivities: nil)

        present(shareVC, animated: true)
    }

    // MARK: - Properties

    var image: UIImage? {
        didSet {
            guard isViewLoaded else { return }
            setImageToImageView()
            rescaleAndCenterImageInScrollView()
        }
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    // MARK: - Private Methods

    private func setImageToImageView() {

        guard let image else { return }
        imageView.image = image
        imageView.frame.size = image.size

    }

    private func setupUI() {
        scrollView.minimumZoomScale = 0.1
        scrollView.maximumZoomScale = 1.25

        setImageToImageView()
        rescaleAndCenterImageInScrollView()
    }

    private func calculateInsets() -> CGPoint {
        let scrollViewContent = scrollView.contentSize
        let visibleRectSize = scrollView.bounds.size

        let x = (scrollViewContent.width - visibleRectSize.width) / 2
        let y = (scrollViewContent.height - visibleRectSize.height) / 2
        return CGPoint(x: x, y: y)
    }

    private func rescaleAndCenterImageInScrollView() {
        let minZoomScale = scrollView.minimumZoomScale
        let maxZoomScale = scrollView.maximumZoomScale

        view.layoutIfNeeded()

        let visibleRectSize = scrollView.bounds.size

        guard let image else { return }
        let imageSize = image.size

        let hScale = visibleRectSize.width / imageSize.width
        let vScale = visibleRectSize.height / imageSize.height
        let fitScale = min(hScale, vScale)

        // увеличиваем масштаб начального изображения (10 %), подсказываем, что можно скроллить
        let scale = min(maxZoomScale, max(minZoomScale, fitScale * 1,1))

        scrollView.setZoomScale(scale, animated: false)
        scrollView.layoutIfNeeded()

        scrollView.setContentOffset(calculateInsets(), animated: false)
    }
}

// MARK: - UIScrollViewDelegate

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }

    func scrollViewDidEndZooming(_ scrollView: UIScrollView, with view: UIView?, atScale scale: CGFloat) {

        let point = calculateInsets()
        let hPadding = point.x
        let vPadding = point.y

        // если изображение больше экрана (т.е при зуме),то отступы не нужны
        let positiveHInset = max(-hPadding, 0)
        let positiveVInset = max(-vPadding, 0)

        let insets = UIEdgeInsets(top: positiveVInset, left: positiveHInset, bottom: positiveVInset, right: positiveHInset)

        scrollView.contentInset = insets
    }
}


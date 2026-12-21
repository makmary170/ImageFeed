//
//  ViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 03.12.2026.
//

import UIKit

final class ImagesListViewController: UIViewController {

    // MARK: - Constants

    private enum Constants {
        static let showSingleImageSegueIdentifier = "ShowSingleImage"
    }

    // MARK: - Private Properties

    private let photoNames: [String] = Array(0..<20).map{ "\($0)"}

    // MARK: - Private Methods

    private func image(at indexPath: IndexPath) -> UIImage? {
        UIImage(named: photoNames[indexPath.row])
    }

    private func setupUI() {
        tableView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
    }

    // MARK: - IBOutlets

    @IBOutlet private var tableView: UITableView!


    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }

    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        return formatter
    }()
}

// MARK: - UITableViewDataSource

extension ImagesListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return photoNames.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: ImagesListCell.reuseIdentifier, for: indexPath)

        guard let imagesListCell = cell as? ImagesListCell else {
            fatalError("Cell error")
        }

        configureCell(for: imagesListCell, with: indexPath)

        return imagesListCell
    }

    func configureCell(for cell: ImagesListCell, with indexPath: IndexPath) {

        guard let image = image(at: indexPath) else { return }

        cell.photoImageView.image = image

        cell.dateLabel.text = dateFormatter.string(from: Date.now)

        let isLiked = indexPath.row.isMultiple(of: 2)
        let likeImage = isLiked ? UIImage(named: "Active") : UIImage(named: "No Active")

        cell.likeButton.setImage(likeImage, for: .normal)
    }
}

// MARK: - UITableViewDelegate

extension ImagesListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: Constants.showSingleImageSegueIdentifier, sender: indexPath)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == Constants.showSingleImageSegueIdentifier {
            guard
                let viewController = segue.destination as? SingleImageViewController,
                let indexPath = sender as? IndexPath
            else {
                assertionFailure("Invalid segue destination")
                return
            }

            let image = image(at: indexPath)
            viewController.image = image

        } else {
            super.prepare(for: segue, sender: sender)
        }
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {

        guard let image = image(at: indexPath) else { return 0 }

        let imageWidth = image.size.width

        let insets = UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16)

        let imageViewWidth = tableView.bounds.width - insets.left - insets.right
        let ratio = imageViewWidth / imageWidth

        let imageViewHeight = image.size.height * ratio

        let cellHeight = imageViewHeight + insets.top + insets.bottom

        return cellHeight
    }
}

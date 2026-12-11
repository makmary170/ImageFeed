//
//  ViewController.swift
//  ImageFeed
//
//  Created by Maria Makarova on 03.12.2026.
//

import UIKit

class ImagesListViewController: UIViewController {

    @IBOutlet private var tableView: UITableView!

    private var photosName: [String] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)

        photosName = Array(0..<20).map{ "\($0)"}
    }

    private func makeImage(indexPath: IndexPath) -> UIImage? {
        UIImage(named: photosName[indexPath.row])
    }

    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        return formatter
    }()
}

extension ImagesListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return photosName.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: ImagesListCell.reuseIdentifier, for: indexPath)

        guard let imageListCell = cell as? ImagesListCell else {
            fatalError("Image error")
        }

        configCell(for: imageListCell, with: indexPath)

        return imageListCell
    }

    func configCell(for cell: ImagesListCell, with indexPath: IndexPath) {

        guard let image = makeImage(indexPath: indexPath) else { return }

        cell.cellImage.image = image

        cell.dateLabel.text = dateFormatter.string(from: Date.now)

        let isLikedButton = indexPath.row.isMultiple(of: 2)
        let likeImage = isLikedButton ? UIImage(named: "Active") : UIImage(named: "No Active")

        cell.likeButton.setImage(likeImage, for: .normal)
    }
}

extension ImagesListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {

        guard let image = makeImage(indexPath: indexPath) else { return 0 }

        let imageWidth = image.size.width

        let inserts = UIEdgeInsets(top: 12, left: 16, bottom: 12, right: 16)

        let imageViewWidth = tableView.bounds.width - inserts.left + inserts.right
        let ratio = imageViewWidth / imageWidth

        let imageViewHeight = image.size.height * ratio

        let cellHeight = imageViewHeight + inserts.top + inserts.bottom

        return cellHeight
    }
}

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

        photosName = Array(0..<20).map{ "\($0)"}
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
            return UITableViewCell()
        }

        configCell(for: imageListCell, with: indexPath)

        return imageListCell
    }

    func configCell(for cell: ImagesListCell, with indexPath: IndexPath) {

        let imageName = photosName[indexPath.row]

        if let image = UIImage(named: imageName) {
            cell.cellImage.image = image

        }  else {
            return
        }

        let dateNow = dateFormatter.string(from: Date.now)
        cell.dateLabel.text = dateNow

        let likedButtonImage = UIImage(named: "Active")
        let noLikedButtonImage = UIImage(named: "No Active")

        let isLikedButton = indexPath.row.isMultiple(of: 2)
        let image = isLikedButton ? likedButtonImage : noLikedButtonImage

        cell.likeButton.setImage(image, for: .normal)
    }
}

extension ImagesListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {

        guard let image = UIImage(named: photosName[indexPath.row]) else { return 0 }

        let imageWidth = image.size.width

        tableView.contentInset = UIEdgeInsets(top: 12, left: 16, bottom: 12, right: 16) // TODO: почему не 16 - 8 ?

        let imageViewWidth = tableView.bounds.width - tableView.contentInset.left + tableView.contentInset.right
        let ratio = imageViewWidth / imageWidth

        let imageViewHeight = image.size.height * ratio

        let cellHeight = imageViewHeight + tableView.contentInset.top + tableView.contentInset.bottom

        return cellHeight
    }
}

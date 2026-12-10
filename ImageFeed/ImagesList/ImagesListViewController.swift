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

        tableView.rowHeight = 200
        photosName = Array(0..<20).map{ "\($0)"}

        tableView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0) // TODO: почему не 16 - 8 ?
    }

    private lazy var dateFormatter: DateFormatter = { // TODO: вынести отдельно
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        return formatter
    }()
}

extension ImagesListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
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

        let myIndex = Int(photosName[indexPath.row])
        if (myIndex?.isMultiple(of: 2)) != nil {
            let likedButtonImage = UIImage(named: "Active")
            cell.likeButton.setImage(likedButtonImage, for: .normal)
        }
    }
}

extension ImagesListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {}

}

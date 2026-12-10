//
//  ImagesListCell.swift
//  ImageFeed
//
//  Created by Maria Makarova on 07.12.2026.
//

import UIKit

final class ImagesListCell: UITableViewCell {
    @IBOutlet private weak var gradientView: UIView!
    static let reuseIdentifier = "ImagesListCell"
    @IBOutlet weak var cellImage: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var likeButton: UIButton!
}


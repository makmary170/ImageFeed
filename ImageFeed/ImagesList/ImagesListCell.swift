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
    @IBOutlet private weak var cellImage: UIImageView!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var likeButton: UIButton!
}


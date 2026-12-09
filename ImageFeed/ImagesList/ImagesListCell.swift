//
//  ImagesListCell.swift
//  ImageFeed
//
//  Created by Maria Makarova on 07.12.2026.
//

import UIKit

final class ImagesListCell: UITableViewCell {
    @IBOutlet private weak var gradientView: GradientView!
    static let reuseIdentifier = "ImagesListCell"
    @IBOutlet private weak var cellImage: UIImageView!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var likeButton: UIButton!
}


class GradientView: UIView {
    required init?(coder: NSCoder) {
        super.init(coder: coder)

        self.initialSetup()
    }

    private func initialSetup() {

        let gradientLayer = CAGradientLayer()
        let startColor = UIColor(red: 26, green: 27, blue: 34, alpha: 0)
        gradientLayer.colors = [startColor, UIColor.ypGradientIOS.cgColor]

        gradientLayer.frame = bounds

        layer.insertSublayer(gradientLayer, at: 0)
    }
}


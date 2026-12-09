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

        // Create a new gradient layer
        let gradientLayer = CAGradientLayer()
        // Set the colors and locations for the gradient layer
        let startColor = UIColor(red: 26, green: 27, blue: 34, alpha: 0)
        gradientLayer.colors = [startColor, UIColor.ypGradientIOS.cgColor]
        gradientLayer.locations = [0.0, 1.0]
//
//        // Set the start and end points for the gradient layer
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)

        // Set the frame to the layer
        gradientLayer.frame = self.bounds

        // Add the gradient layer as a sublayer to the background view
        layer.insertSublayer(gradientLayer, at: 0)
    }
}


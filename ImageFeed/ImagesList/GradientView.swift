//
//  GradientView.swift
//  ImageFeed
//
//  Created by Maria Makarova on 10.12.2026.
//

import UIKit

final class GradientView: UIView {

    private let gradient = CAGradientLayer()

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        gradient.colors = [UIColor.ypStartGradientIOS, UIColor.ypGradientIOS.cgColor]
        gradient.frame = bounds

        layer.insertSublayer(gradient, at: 0)
    }
}

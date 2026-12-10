//
//  GradientView.swift
//  ImageFeed
//
//  Created by Maria Makarova on 10.12.2026.
//

import UIKit

final class GradientView: UIView {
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

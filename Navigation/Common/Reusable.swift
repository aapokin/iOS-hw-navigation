//
//  Reusable.swift
//  Navigation
//
//  Created by Artem Apokin on 25.06.2025.
//

import UIKit

protocol ReusableView: AnyObject {
    static var identifier: String { get }
}

extension UICollectionViewCell: ReusableView {
    static var identifier: String {
        return String(describing: self)
    }
}

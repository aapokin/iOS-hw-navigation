//
//  UITExtView+Extensions.swift
//  Navigation
//
//  Created by Artem Apokin on 09.09.2025.
//
import UIKit

extension UITextField {
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
}

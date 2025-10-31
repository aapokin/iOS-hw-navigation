//
//  CustomButton.swift
//  Navigation
//
//  Created by Artem Apokin on 15.08.2025.
//

import UIKit

final class CustomButton: UIButton {
    
    var actionHandler: (() -> Void)?
    
    init(title: String,
         titleColor: UIColor = .white,
         backgroundColor: UIColor = .blue,
         titleSize: CGFloat = 16,
         onTap: (() -> Void)? = nil) {
        
        self.actionHandler = onTap
        
        super.init(frame: .zero)
        
        self.setTitle(title, for: .normal)
        self.setTitleColor(titleColor, for: .normal)
        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = 4
        
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.7
        self.layer.shadowOffset = CGSize(width: 4, height: 4)
        self.layer.shadowRadius = 4
        
        self.clipsToBounds = false
        self.titleLabel?.font = UIFont.boldSystemFont(ofSize: titleSize)
        
        addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        self.translatesAutoresizingMaskIntoConstraints = false
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc func buttonTapped() {
        actionHandler?()
    }
}

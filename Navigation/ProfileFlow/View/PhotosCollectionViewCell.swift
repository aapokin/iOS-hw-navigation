//
//  PhotosCollectionViewCell.swift
//  Navigation
//
//  Created by Artem Apokin on 25.06.2025.
//

import UIKit

class PhotosCollectionViewCell: UICollectionViewCell {
    
    private lazy var imageView: UIImageView = {
        
        let imageView = UIImageView(frame: .zero)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        imageView.contentMode = .scaleAspectFill
        return imageView
        
    }()
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override init(frame: CGRect) {
        super.init(frame: .zero)
        
        setupView()
        setupSubviews()
        setupLayouts()
    }
    
    private func setupView() {
        
        contentView.clipsToBounds = true
        contentView.backgroundColor = .white
        
    }
    
    private func setupSubviews() {
        
        contentView.addSubview(imageView)

    }
    
    private func setupLayouts() {
        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.heightAnchor.constraint(equalTo: contentView.heightAnchor),
        ])
    }
    
    // MARK: - Public

    func setup(
        with image: Images
    ) {

        imageView.image = UIImage(named: image.image)

    }
    
    // реализация для арианта когда приходит картинка класса UIImage
    func setup(
        with image: UIImage
    ) {

        imageView.image = image

    }
    
}

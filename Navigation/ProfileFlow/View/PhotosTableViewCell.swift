//
//  PhotosTableViewCell.swift
//  Navigation
//
//  Created by Artem Apokin on 18.06.2025.
//

import UIKit

class PhotosTableViewCell: UITableViewCell {
    
    private enum Constants {

        static let basicSpacing: CGFloat = 12.0
        static let horizontalImagesPadding: CGFloat = 12.0
        static let showButtonSIze: CGFloat = 20.0
        
        static let imageViewCornerRadius: CGFloat = 6.0
        
        static let snapshotCount: Int = 4

    }
    
    private lazy var title: UILabel = {
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        label.numberOfLines = 1
        label.text = "Photos"
        
        return label
        
    }()
    
    
    
    private lazy var snapshotView:  [UIImageView] = []
    
    
    private lazy var showGalleryButton: UIButton = {
        
        let button = UIButton(type: .custom)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("->", for: .normal)
        button.setTitleColor(.black, for: .normal)
        
        return button
           
    }()
   
    
    
    // MARK: - Lifecycle
    
    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        
        super.init(
            style: .subtitle,
            reuseIdentifier: reuseIdentifier
        )
        
        createSnapShots()
        
        tuneView()
        addSubviews()
        setupConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func createSnapShots() {
        
        snapshotView.removeAll()
        
        
        for _ in 0..<Constants.snapshotCount {
            let imageView = UIImageView()

            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.clipsToBounds = true
            imageView.contentMode = .scaleAspectFill
            imageView.backgroundColor = .gray
            imageView.layer.cornerRadius = Constants.imageViewCornerRadius
            
            snapshotView.append(imageView)
            }
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        isHidden = false
        isSelected = false
        isHighlighted = false
        
    }
    
    // @link https://stackoverflow.com/a/72277752
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        guard let view = selectedBackgroundView else {
            return
        }
        
        contentView.insertSubview(view, at: 0)
        selectedBackgroundView?.isHidden = !selected
    }
    
    // MARK: - Private
    
    private func tuneView() {
        
        backgroundColor = .gray
        contentView.backgroundColor = .white
        translatesAutoresizingMaskIntoConstraints = false
        
        accessoryView = nil
        selectionStyle = .none
        
    }
    
    private func addSubviews() {
        
        contentView.addSubview(title)
        
        for i in 0..<snapshotView.count {
            contentView.addSubview(snapshotView[i])
        }

        contentView.addSubview(showGalleryButton)
        
    }
    
    private func setupConstraints() {
        
        
        NSLayoutConstraint.activate([
            
            title.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.basicSpacing),
            title.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.basicSpacing),
            
            snapshotView[0].leadingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: Constants.basicSpacing),
               
            showGalleryButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.basicSpacing),
            showGalleryButton.centerYAnchor.constraint(equalTo: title.centerYAnchor),
            showGalleryButton.heightAnchor.constraint(equalToConstant: Constants.showButtonSIze),
            showGalleryButton.widthAnchor.constraint(equalToConstant: Constants.showButtonSIze),
            
            contentView.bottomAnchor.constraint(equalTo: snapshotView[0].bottomAnchor, constant: Constants.basicSpacing)
            
        ])
        
        let snapshotWidth: CGFloat = calculateImageWidth()
        let snapshotHeight: CGFloat = snapshotWidth
        
        for i in 0..<snapshotView.count {
            snapshotView[i].topAnchor.constraint(
                equalTo: title.bottomAnchor,
                constant: Constants.basicSpacing).isActive = true

            snapshotView[i].widthAnchor.constraint(equalToConstant: snapshotWidth).isActive = true
            snapshotView[i].heightAnchor.constraint(equalToConstant: snapshotHeight).isActive = true
            
            if i == 0 {
                snapshotView[i].leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.basicSpacing).isActive = true
            }
            
            if i > 0 && i < snapshotView.count {
                snapshotView[i].leadingAnchor.constraint(equalTo: snapshotView[i - 1].trailingAnchor, constant: Constants.horizontalImagesPadding).isActive = true
            }
            
            if i == snapshotView.count - 1 {
                snapshotView[i].trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.basicSpacing).isActive = true
            }
        }
        
    }
    
    private func calculateImageWidth() -> CGFloat {
     
        let screenWidth = UIScreen.main.bounds.width
        let inlineoffset: CGFloat = Constants.horizontalImagesPadding * CGFloat((snapshotView.count - 1))
        let offSidesOffset: CGFloat = 2 * Constants.basicSpacing
        
        return (screenWidth - inlineoffset - offSidesOffset) / CGFloat(snapshotView.count)
        
    }
    
    // MARK: - Public
    
    func update() {
        
        let images = Images.takeAFewFirstImages(count: Constants.snapshotCount)
        
        for i in 0..<Constants.snapshotCount {
            
//            snapshotView[i].image = UIImage(named: Images.takeARandomImage().image)
            
            snapshotView[i].image = UIImage(named: images[i].image)
            
        }
                
    }
}

//
//  PostTableViewCell.swift
//  Navigation
//
//  Created by Artem Apokin on 18.06.2025.
//

import UIKit
import StorageService

class PostTableViewCell: UITableViewCell {
    

    private lazy var authorLabel: UILabel = {
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textColor = .black
        label.numberOfLines = 2
        return label
    }()
    
    private lazy var postImageView: UIImageView = {
       
        let imageView = UIImageView()

        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "profileImage")
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .black
        
        return imageView
        
    }()
    
    private lazy var descriptionTextView: UITextView = {
        
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        textView.textColor = .systemGray
        textView.isScrollEnabled = false
        textView.isEditable = false
        textView.isUserInteractionEnabled = false
        
        return textView
        
    }()
    
    private lazy var likesCountLabel: UILabel = {
        
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
            label.textColor = .black
            
            return label
        
    }()
   
    
    private lazy var viewsCountLabel: UILabel = {
        
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
            label.textColor = .black
            
            return label
        
    }()
    
    private lazy var favoriteIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "star.fill")
        imageView.tintColor = .systemYellow
        imageView.isHidden = true // по умолчанию скрыта
        return imageView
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

        tuneView()
        addSubviews()
        setupConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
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
        
        contentView.addSubview(authorLabel)
        contentView.addSubview(postImageView)
        contentView.addSubview(descriptionTextView)
        contentView.addSubview(likesCountLabel)
        contentView.addSubview(viewsCountLabel)
        contentView.addSubview(favoriteIcon)
        
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            authorLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16.0),
            authorLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            authorLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16.0),
            
            postImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            postImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            postImageView.topAnchor.constraint(equalTo: authorLabel.bottomAnchor, constant: 12),
            postImageView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.width),
            
            descriptionTextView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16.0),
            descriptionTextView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            descriptionTextView.topAnchor.constraint(equalTo: postImageView.bottomAnchor, constant: 16.0),
            //descriptionTextView.heightAnchor.constraint(equalToConstant: 20),
            
            likesCountLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16.0),
            //likesCountLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            likesCountLabel.topAnchor.constraint(equalTo: descriptionTextView.bottomAnchor, constant: 16.0),
            likesCountLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16.0),
            
            viewsCountLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16.0),
            viewsCountLabel.topAnchor.constraint(equalTo: descriptionTextView.bottomAnchor, constant: 16.0),
            viewsCountLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16.0),
            
            favoriteIcon.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            favoriteIcon.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            favoriteIcon.widthAnchor.constraint(equalToConstant: 24),
            favoriteIcon.heightAnchor.constraint(equalToConstant: 24),
        ])
    }
    
    
    // MARK: - Public
    
    func update(_ model: Post) {
        
        authorLabel.text = model.author
        postImageView.image = UIImage(named: model.image)
        descriptionTextView.text = model.description
        likesCountLabel.text = "Likes: \(model.likes)"
        viewsCountLabel.text = "Views: \(model.views)"
        
    
        favoriteIcon.isHidden = !FavoritesDataManager.shared.checkFavoringPost(id: model.id) 

    }
}

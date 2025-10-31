//
//  ProfileHeaderView.swift
//  Navigation
//
//  Created by Artem Apokin on 16.05.2025.
//

import UIKit

class ProfileHeaderView: UITableViewCell {
    
    weak var delegate: ImageSelectionDelegate?
    
    //private let userService: CurrentUserService
    //private let loggedUser: User?
    
//    var currentUser: User = User(login: "Mock", fullName: "Mock", status: "Mock", avatar: UIImage(systemName: "person.fill")!)
    
    
    var statusText: String = ""
    
    // вью для размещения элементов
    let subView: UIView = {
        let subView = UIView()
        subView.translatesAutoresizingMaskIntoConstraints = false
        subView.backgroundColor = .systemGray3
        
        return subView
        
    }()
    
    let imageSize: CGFloat = 100
    
    lazy var profileImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFit
        imageView.layer.borderWidth = 3
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.cornerRadius = imageSize / 2
        
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleAvatarTap))
        tapGesture.numberOfTapsRequired = 1
        imageView.isUserInteractionEnabled = true
        imageView.addGestureRecognizer(tapGesture)
        
        return imageView
        
    }()
    
    lazy var  nameLabel: UITextField = {
        let nameLabel = UITextField()
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        

        nameLabel.font = UIFont.boldSystemFont(ofSize: 18)
        nameLabel.textColor = UIColor.black
        
        return nameLabel
        
    }()
    
    
    lazy var  descriptionTextView: UITextField = {
        let descriptionTextView = UITextField()
        descriptionTextView.translatesAutoresizingMaskIntoConstraints = false


        
        descriptionTextView.font = UIFont.systemFont(ofSize: 14)
        descriptionTextView.textColor = UIColor.gray
        
        return descriptionTextView
    }()
    
    
    lazy var statusTextField: UITextField = {
        let statusTextField = UITextField()
        statusTextField.translatesAutoresizingMaskIntoConstraints = false
    
        
        statusTextField.font = UIFont.systemFont(ofSize: 14)
        statusTextField.textColor = UIColor.gray
        
        statusTextField.font = UIFont.systemFont(ofSize: 15)
        statusTextField.textColor = .black
        statusTextField.backgroundColor = .white
        statusTextField.layer.borderWidth = 1
        statusTextField.layer.borderColor = UIColor.black.cgColor
        statusTextField.layer.cornerRadius = 12
        
        statusTextField.addTarget(self, action: #selector(statusTextChanged), for: .editingChanged)
        
        statusTextField.setLeftPaddingPoints(10)
        
        return statusTextField
    }()
    
    lazy var customButton: UIButton = {
        let customButton = UIButton()
        
        customButton.translatesAutoresizingMaskIntoConstraints = false
        customButton.backgroundColor = .blue
        customButton.layer.cornerRadius = 4
        customButton.clipsToBounds = false
        customButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        // для задачи без Звёздочки
        //setTitle("Show status", for: .normal)
        
        customButton.setTitle("Set status", for: .normal)
        
        customButton.setTitleColor(.white, for: .normal)
        
        // Настройка тени
        customButton.layer.shadowColor = UIColor.black.cgColor
        customButton.layer.shadowOpacity = 0.7
        customButton.layer.shadowOffset = CGSize(width: 4, height: 4)
        customButton.layer.shadowRadius = 4
        customButton.addTarget(self, action: #selector(statusButtonPresssed), for: .touchUpInside)

        return customButton
    }()
    
    
    
    lazy var  aoneMoreButton: UIButton = {
        
        let aoneMoreButton = UIButton()
        aoneMoreButton.translatesAutoresizingMaskIntoConstraints = false
        aoneMoreButton.setTitle("Еще одна кнопка", for: .normal)
        aoneMoreButton.backgroundColor = .blue
        aoneMoreButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        aoneMoreButton.setTitleColor(.white, for: .normal)
        
        return aoneMoreButton
        
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
            super.init(style: style, reuseIdentifier: reuseIdentifier)
            setupUI()
            setupSizesWithConstraints()
        }
    
    
    required init?(coder aDecoder: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
        
    }
    
    private func setupUI() {
        translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(subView)
        subView.addSubview(profileImageView)
        subView.addSubview(nameLabel)
        subView.addSubview(descriptionTextView)
        subView.addSubview(customButton)
        subView.addSubview(statusTextField)
        
        
        
    }
    
    private func setupSizesWithConstraints() {
            
        
        
            NSLayoutConstraint.activate([
        
                //subView.heightAnchor.constraint(equalToConstant: 220),
                subView.widthAnchor.constraint(equalTo:  contentView.widthAnchor),
                subView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                subView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
                subView.topAnchor.constraint(equalTo: contentView.topAnchor),
                subView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                
                profileImageView.heightAnchor.constraint(equalToConstant: imageSize),
                profileImageView.widthAnchor.constraint(equalToConstant: imageSize),
                profileImageView.leadingAnchor.constraint(equalTo: subView.leadingAnchor, constant: 16),
                profileImageView.topAnchor.constraint(equalTo: subView.topAnchor, constant: 16),
                
                nameLabel.heightAnchor.constraint(equalToConstant: 30),
                nameLabel.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 16),
                nameLabel.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -16),
                nameLabel.topAnchor.constraint(equalTo: subView.topAnchor, constant: 27),
                
                customButton.leadingAnchor.constraint(equalTo: subView.leadingAnchor, constant: 16),
                customButton.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -16),
                customButton.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: 40),
                customButton.heightAnchor.constraint(equalToConstant: 40),
                
                descriptionTextView.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 16),
                descriptionTextView.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -16),
                descriptionTextView.heightAnchor.constraint(equalToConstant: 40),
                descriptionTextView.bottomAnchor.constraint(equalTo: statusTextField.topAnchor, constant: -16),
                
                statusTextField.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 16),
                statusTextField.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -16),
                statusTextField.heightAnchor.constraint(equalToConstant: 40),
                statusTextField.bottomAnchor.constraint(equalTo: customButton.topAnchor, constant: -10),
            
            ])
    }
      
    @objc func statusButtonPresssed() {
        
        guard !statusText.isEmpty else { return }
        
        descriptionTextView.text = statusText
        statusTextField.text = nil
        
    }
    
    @objc func statusTextChanged() {
        
        statusText = statusTextField.text ?? ""
        
    }
    
    @objc func handleAvatarTap() {
        
        delegate?.didSelectImage(profileImageView)
        
    }
    
    
}



//
//  ProfileViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 13.05.2025.
//

import UIKit
import StorageService

class ProfileViewController: UIViewController, ImageSelectionDelegate {
    

    var user: User?
    
    
    let imageSize: CGFloat = 100
    lazy var avatarImageView: UIImageView = {
        
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        //        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.borderWidth = 3
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.cornerRadius = imageSize / 2
        
        return imageView
    }()
    
    var avatarFrame: CGRect!
    
    var overlayView: UIView!
    var closeButton: UIButton!
    
    fileprivate let posts = Post.make()
    
    fileprivate let images = Images.make()
    
    private lazy var tableView: UITableView = {
        
        let tv = UITableView.init(
            frame: .zero,
            style: .plain)
        tv.backgroundColor = .systemGray3
        tv.translatesAutoresizingMaskIntoConstraints = false
        
        return tv
        
    }()
    
    
    private enum CellReuseID: String {
        case base = "BaseTableViewCell_ReuseID"
        case post = "PostTableViewCell_ReuseID"
        case gallery = "PhotosTableViewCell_ReuseID"
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

        
        
        viewSetup()
        addSubViews()
        setupConstraints()
        
        tuneTableView()
        
        actionsSetup()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        tableView.indexPathsForSelectedRows?.forEach{ indexPath in
            tableView.deselectRow(
                at: indexPath,
                animated: animated
            )
        }
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
    }
    
    
    private func viewSetup() {
        
        #if DEBUG
        view.backgroundColor = .systemYellow // Цвет фона для отладочной версии (Debug)
        print("Debug mode")
        #else
        view.backgroundColor = .white      // Цвет фона для релизной версии (Release)
        print("Release mode")
        #endif
        
    }
    
    private func addSubViews() {
        
        view.addSubview(tableView)
        
    }
    
    
    private func setupConstraints() {
        
        let safeAreaGuide = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
        ])
        
    }
    
    private func tuneTableView() {
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 200.0
        
        tableView.tableHeaderView = UIView()
        tableView.tableFooterView = UIView()
        
        // Указываем, с какими классами ячеек будет работать таблица
        tableView.register(
            PostTableViewCell.self,
            forCellReuseIdentifier: CellReuseID.post.rawValue
        )
        
        tableView.register(
            PhotosTableViewCell.self,
            forCellReuseIdentifier: CellReuseID.gallery.rawValue
        )
        
        // Указываем основные делегаты таблицы
        tableView.dataSource = self
        tableView.delegate = self
        
    }
    
    func didSelectImage(_ image: UIImageView?) {
        
        if let selectedImage = image {
            
            animateAvatarExpansion(selectedImage)
            
        }
    }
    
    private func actionsSetup() {
        let doubleTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(handleDoubleTap(_:)))
        doubleTapRecognizer.numberOfTapsRequired = 2
        //      doubleTapRecognizer.delegate = self // если нужно, чтобы не конфликтовал с другими жестами
        tableView.addGestureRecognizer(doubleTapRecognizer)
    }
    
    // Обработчик двойного тапа
    @objc private func handleDoubleTap(_ gestureRecognizer: UITapGestureRecognizer) {
        let location = gestureRecognizer.location(in: tableView)
        if let indexPath = tableView.indexPathForRow(at: location) {
            switch indexPath.section {
            case 0:
                return
                
            case 1:
                let post = posts[indexPath.row]
                DispatchQueue.global(qos: .userInitiated).async { if !FavoritesDataManager.shared.checkFavoringPost(id: post.id) {
                    
                    let image = UIImage(named: post.image) ?? UIImage(named: "profile")
                    guard let dataImage = image?.pngData() else { return }
                    
                    FavoritesDataManager.shared.savePost(
                        text: post.description,
                        author: post.author,
                        image: dataImage,
                        id: post.id)
                    
                    print("\(post.author) saved to favorites")}
                    else {
                        FavoritesDataManager.shared.deletePost(withId: post.id)
                    }
                            
                            DispatchQueue.main.async {
                                self.tableView.reloadData()
                            }
                        }
                
            default:
                fatalError("Invalid section index")
            }
        }
    }
}


extension ProfileViewController: UITableViewDataSource {
    
    func numberOfSections(
        in tableView: UITableView
    ) -> Int {
        2
    }
    
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return posts.count
        default:
            return 0
        }
    }
    
    func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        guard section == 0 else { return nil }
        
        
        
        if let user = user {
         //   let headerInSection = ProfileHeaderView(currentUser: user)
            
            let headerInSection = ProfileHeaderView()
            headerInSection.profileImageView.image = user.avatar
            headerInSection.nameLabel.text = user.fullName
            headerInSection.descriptionTextView.text = user.status
            headerInSection.statusTextField.placeholder = user.status
            headerInSection.delegate = self
            return headerInSection

        } else {
            let headerInSection = ProfileHeaderView()
            headerInSection.delegate = self
            return headerInSection
        }
        
    }
    
    func tableView(
        _ tableView: UITableView,
        heightForHeaderInSection section: Int
    ) -> CGFloat {
        guard section == 0 else { return 0 }
        return 220
    }
    
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: CellReuseID.gallery.rawValue,
                for: indexPath
            ) as? PhotosTableViewCell else {
                fatalError("could not dequeueReusableCell")
            }
            
            cell.update()
            
            return cell
            
        case 1:
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: CellReuseID.post.rawValue,
                for: indexPath
            ) as? PostTableViewCell else {
                fatalError("could not dequeueReusableCell")
            }
            
            cell.update(posts[indexPath.row])
            
            return cell
            
        default:
            fatalError("Invalid section index")
            
        }
    }
    
    // Обработка нажатий на элементы таблицы
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.section {
        case 0:
            let imagesVC = PhotosViewController()
            imagesVC.title = "Photo Gallery"
            navigationController?.navigationBar.isHidden = false
            navigationController?.pushViewController(imagesVC, animated: true)
            
        case 1:
            return
        default:
            fatalError("Invalid section index")
        }
    }
    
    
    
}
extension ProfileViewController {
    
    
    
    private func animateAvatarExpansion(_ imageView: UIImageView) {
        
        
        
        avatarImageView.image = imageView.image
        
        avatarFrame = imageView.convert(imageView.bounds, to: view)
        avatarImageView.frame = avatarFrame
        
        let safeAreaGuide = view.safeAreaLayoutGuide
        
        overlayView = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: view.bounds.height))
        overlayView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        overlayView.translatesAutoresizingMaskIntoConstraints = false
        overlayView.alpha = 0
        
        view.addSubview(overlayView)
        view.addSubview(avatarImageView)
        view.bringSubviewToFront(avatarImageView)
        
        avatarFrame = imageView.convert(imageView.bounds, to: overlayView)
        
        NSLayoutConstraint.activate([
            overlayView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            overlayView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
            overlayView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor)
        ])
        
        // Добавляем кнопку закрытия
        closeButton = UIButton(type: .system)
        closeButton.setTitle("✕", for: .normal)
        closeButton.tintColor = .white
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 24)
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        overlayView.addSubview(closeButton)
        
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: overlayView.topAnchor, constant: 20),
            closeButton.trailingAnchor.constraint(equalTo: overlayView.trailingAnchor, constant: -20)
        ])
        
        // Начинаем основную анимацию (аватар + оверлей)
        
        let padding: CGFloat = 10 // Отступ вокруг изображения
        
        // Рассчитываем новый прямоугольник (targetRect) для анимации:
        
        let targetRect = CGRect(
            x: padding, // Левый край с отступом
            y: (self.overlayView.bounds.height / 2 - self.overlayView.bounds.width / 2 - padding * 2), // Центр по вертикали
            width: self.overlayView.bounds.width - 2 * padding, // Ширина с учётом отступов
            height: self.overlayView.bounds.width - 2 * padding // Высота такая же, как ширина (квадратная форма)
        )
        
        UIView.animate(withDuration: 0.5, animations: {
            self.avatarImageView.frame = targetRect
            
            let radiusAnimation = CABasicAnimation(keyPath: "cornerRadius")
            radiusAnimation.fromValue = self.avatarImageView.layer.cornerRadius
            radiusAnimation.toValue = 0
            radiusAnimation.duration = 0.5
            self.avatarImageView.layer.add(radiusAnimation, forKey: "cornerRadius")
            self.avatarImageView.layer.cornerRadius = 0
            
            self.overlayView.alpha = 1
        }, completion: { _ in
            UIView.animate(withDuration: 0.3) {
                self.closeButton.alpha = 1
            }
        })
        
    }
    
    @objc private func closeTapped() {
        // Обратная анимация (скрываем всё обратно)
        UIView.animate(withDuration: 0.3, animations: { [weak self] in
            guard let self = self else { return }
            
            self.closeButton.alpha = 0
        }, completion: { _ in
            UIView.animate(withDuration: 0.5, animations: { [weak self] in
                guard let self = self else { return }
                
                // Возвращаем размеры аватара назад
                self.avatarImageView.frame = avatarFrame
                
                
                let radiusAnimation = CABasicAnimation(keyPath: "cornerRadius")
                radiusAnimation.fromValue = self.avatarImageView.layer.cornerRadius
                radiusAnimation.toValue = avatarFrame.width / 2
                radiusAnimation.duration = 0.5
                self.avatarImageView.layer.add(radiusAnimation, forKey: "cornerRadius")
                self.avatarImageView.layer.cornerRadius = avatarFrame.width / 2
                
                // Скрываем оверлей
                self.overlayView.alpha = 0
            }) { _ in
                // Убираем оверлей и кнопку после завершения всей анимации
                
                self.avatarImageView.removeFromSuperview()
                self.closeButton.removeFromSuperview()
                self.overlayView.removeFromSuperview()
            }
        })
    }
}

extension ProfileViewController: UITableViewDelegate {}

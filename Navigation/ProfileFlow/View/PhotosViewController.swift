//
//  PhotosViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 25.06.2025.
//

import UIKit
import iOSIntPackage


class PhotosViewController: UIViewController, ImageLibrarySubscriber {
    
    private enum Constants {
        
        static let basicSpacing: CGFloat = 8.0
        static let imagesInRow: Int = 3
        
    }
    
    
    fileprivate lazy var images: [Images] = Images.make()
    var start = Date()
    
    // Массив фотографий который ,eltn поплняться через обсервер
    private lazy var recivedImages: [UIImage] = []
    
    // сервис для обращения к фасаду библиотеки
    private let imagePublisher = ImagePublisherFacade()
    
    // сервис для фильтров
    private let imageProcessor = ImageProcessor()
    
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        
        let collectionView = UICollectionView(frame: .zero,
                                              collectionViewLayout: layout)
        
        collectionView.backgroundColor = .systemBackground
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        collectionView.register(
            PhotosCollectionViewCell.self,
            forCellWithReuseIdentifier: PhotosCollectionViewCell.identifier
        )
        
        return collectionView
        
    }()
    
    
    deinit {
         imagePublisher.removeSubscription(for: self)
     }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //подписываем вьюконтроллер в качестве наблюдателя
////        imagePublisher.subscribe(self)
//        
//        
//        
//        // запускаем функцию добавления изображений в массив по таймеру
//        imagePublisher.addImagesWithTimer(
//               time: 0.5,
//               // добавил побольше, чтобы появились все картинки (но могут и все равно не все)
//               repeat: images.count * 2,
//               userImages: images.compactMap { UIImage(named: $0.image) }
//           )
        
        images = Images.make()
        
        
        
        if #available(iOS 16.0, *) {
            start = Date()
            
        } else {
            print("Измерение невозможно на iOS < 16")
        }
        

        
        setupView()
        setupSubView()
        setupLayouts()
        
        
    }
    
    func processImages(withQoS qos: QualityOfService) {
        imageProcessor.processImagesOnThread(
            sourceImages: images.compactMap( { UIImage(named: $0.image ) }),
            filter: .motionBlur(radius: 10),
            qos: qos
        ) { [weak self] processedImages in
            let end = Date()
            let duration = end.timeIntervalSince(self?.start ?? Date())
            print("Обработка изображений QoS: \(qos), заняла: \(duration) секунд")
            
            DispatchQueue.main.async {
                self?.recivedImages = processedImages.compactMap { $0.map { UIImage(cgImage: $0) } }
                self?.collectionView.reloadData()
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            
            // Показываем navigation bar при появлении экрана
            self.navigationController?.setNavigationBarHidden(false, animated: true)
        }
        
        override func viewDidDisappear(_ animated: Bool) {
            super.viewDidDisappear(animated)
            
            // Скрываем navigation bar при уходе с экрана
            self.navigationController?.setNavigationBarHidden(true, animated: false)
        }
    
    
    
    
    private func setupView() {
        
        view.backgroundColor = .systemBackground
        title = "Photo Gallery"
        
    }
    
    private func setupSubView() {
        
        setupCollectionView()
        
    }
    
    private func setupCollectionView() {
        
        view.addSubview(collectionView)
        
        collectionView.dataSource = self
        collectionView.delegate = self
        
    }
    
    private func setupLayouts() {
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: safeArea.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor),
            
    ])
    }
    

}

extension PhotosViewController: UICollectionViewDataSource {
    
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        images.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: PhotosCollectionViewCell.identifier,
            for: indexPath) as! PhotosCollectionViewCell
        
        let image = images[indexPath.row]
        cell.setup(with: image)
        
        return cell
    }
}

extension PhotosViewController: UICollectionViewDelegateFlowLayout {
    
    private func itemWidth(
        for width: CGFloat,
        spacing: CGFloat
    ) -> CGFloat {
        let itemsInRow: CGFloat = CGFloat(Constants.imagesInRow)
        
        let totalSpacing: CGFloat = 2 * Constants.basicSpacing + (itemsInRow - 1) * Constants.basicSpacing
        let finalWidth = (width - totalSpacing) / itemsInRow
        
        return floor(finalWidth)
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        let width = itemWidth(
            for: view.frame.width,
            spacing: Constants.basicSpacing
        )
        let height: CGFloat = width
        
        return CGSize(width: width, height: height)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        insetForSectionAt section: Int
    ) -> UIEdgeInsets {
        UIEdgeInsets(
            top: Constants.basicSpacing,
            left: Constants.basicSpacing,
            bottom: Constants.basicSpacing,
            right: Constants.basicSpacing
        )
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumLineSpacingForSectionAt section: Int
    ) -> CGFloat {
        Constants.basicSpacing
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumInteritemSpacingForSectionAt section: Int
    ) -> CGFloat {
        Constants.basicSpacing
    }
    
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        print("Did select cell at \(indexPath.row)")
        
        let image = images[indexPath.row]
        print(image.image)

    }
    
    
}

extension PhotosViewController {
    
    
    // при изменении состава в наблюдаемом вызвается функция
    func receive(images: [UIImage]) {
        
        
        // находим в полученном массиве новые элементы
        let newImages = images.filter { !self.recivedImages.contains($0) }
        
        // добавляем новый элементы в массив с полученными изображениями
        self.recivedImages.append(contentsOf: newImages)
        
        collectionView.reloadData()
        
        // скролить на самый нижний ряд фоток, чтобы видеть что добавляется
        let item = IndexPath(item: self.recivedImages.count - 1, section: 0)
        collectionView.scrollToItem(at: item, at: .bottom, animated: true)
    }
    
    
    
    
}

//
//  Coordinator.swift
//  Navigation
//
//  Created by Artem Apokin on 25.08.2025.
//

import UIKit

typealias Action = () -> Void


// Координатор одного таба (потока) в нём будем хранить родительский координатор
protocol FlowCoordinator: AnyObject {
    
    var parentCoordinator: MainBaseCoordinator? { get set }
    
}

// хранить рутовый экран с которого мы начинаем
protocol Coordinator: FlowCoordinator {
    
    var rootViewController: UIViewController { get set }
    func start() -> UIViewController
    
    @discardableResult func resetToRoot() -> Self
    
}


extension Coordinator {
    
    // определяет навигационный контроллер через преобразование типа rootViewController
    var navigationRootViewController: UINavigationController? {
        get {
            rootViewController as? UINavigationController
        }
    }
    
    // "возвращает самый первый экран"
    func resetToRoot() -> Self {
        navigationRootViewController?.popToRootViewController(animated: false)
        return self
    }
    
}



// Протоколы для экранов навигации (вкладок таб бара)
protocol FeedBaseCoordinator: Coordinator {
    
    func showPostView()
    
}


protocol ProfileBaseCoordinator: Coordinator {
    
    func showGalleryView()
    
}

protocol FavoritesBaseCoordinator: Coordinator {
    
    func showFavoritesView()
    
}

// Босс координатор хранит сущности таббаров
protocol MainBaseCoordinator: FlowCoordinator {
    
    var feedCoordinator: FeedBaseCoordinator { get }
    var profileCoordinator: ProfileBaseCoordinator { get }
    
    func moveTo(flow: AppFlow)
    
}

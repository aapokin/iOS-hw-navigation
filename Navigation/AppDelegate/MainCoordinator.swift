//
//  MainCoordinator.swift
//  Navigation
//
//  Created by Artem Apokin on 25.08.2025.
//

import UIKit

// выбор потока череp enum
enum AppFlow {
    case feed
    case profile
    case favorites
}

class MainCoordinator: MainBaseCoordinator {
    
    var parentCoordinator: MainBaseCoordinator?
    
    lazy var feedCoordinator: FeedBaseCoordinator = FeedCoordinator()
    lazy var profileCoordinator: ProfileBaseCoordinator = ProfileCoordinator()
    lazy var favoritesCoordinator: FavoritesBaseCoordinator = FavoritesCoordinator()
    lazy var tabBarController: UITabBarController = UITabBarController()
    
    lazy var navigationController: UINavigationController = UINavigationController()
    
    func start() -> UIViewController {
        
        showLogin()
        return navigationController
        
    }
    
    private func showLogin() {
        let loginVC = LoginViewControllerRealm()
        loginVC.delegate = self
        navigationController.viewControllers = [loginVC]
    }
    
    private func showMainTabs() {
        let feedVC = feedCoordinator.start()
        feedCoordinator.parentCoordinator = self
        feedVC.tabBarItem = UITabBarItem(title: "Лента", image: UIImage(systemName: "list.bullet"), tag: 0)
        
        let profileVC = profileCoordinator.start()
        profileCoordinator.parentCoordinator = self
        profileVC.tabBarItem = UITabBarItem(title: "Профиль", image: UIImage(systemName: "person.fill"), tag: 1)
        
        let favoritesVC = favoritesCoordinator.start()
        favoritesVC.tabBarItem = UITabBarItem(title: "Избранное", image: UIImage(systemName: "star"), tag: 2)
        
        tabBarController.viewControllers = [feedVC, profileVC, favoritesVC]
        
        // Заменяем стек навигации на таббар
        navigationController.setViewControllers([tabBarController], animated: true)
    }
    
    func moveTo(flow: AppFlow) {
        switch flow {
        case .feed:
            tabBarController.selectedIndex = 0
        case .profile:
            tabBarController.selectedIndex = 1
        case .favorites:
            tabBarController.selectedIndex = 2
        }
    }
    
    func resetToRoot() -> Self {
        
        feedCoordinator.resetToRoot()
        moveTo(flow: .feed)
        return self
        
    }
    
    
}


extension MainCoordinator: LoginViewControllerRealmDelegate {
    func loginDidSucceed() {
        // После успешного входа показываем основной интерфейс
        showMainTabs()
    }
}

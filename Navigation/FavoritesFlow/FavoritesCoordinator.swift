//
//  FavoritesCoordinator.swift
//  Navigation
//
//  Created by Artem Apokin on 23.10.2025.
//

import UIKit

class FavoritesCoordinator: FavoritesBaseCoordinator {

    


    var parentCoordinator: MainBaseCoordinator?
    lazy var rootViewController: UIViewController = UIViewController()
    
    func start() -> UIViewController {
        
//      let viewModel = FavoritesViewModel()
//        viewModel.onDetail = { [weak self] in
//            
//            //метод который вызывается при нажатии на кнопку (навигация через вьюмодель!)
//     //       self?.showPostView()
//        }
        let module = FavoritesViewController()
        
        rootViewController = UINavigationController(rootViewController: module)
        
        return rootViewController
        
        
    }
    
    
    func showFavoritesView() {
        
        
        let viewModel = PostViewViewModel(sourceTitle: "координатор")
//        viewModel.onClose = { [weak self] in
//            self?.parentCoordinator?.moveTo(flow: .profile)
//        }
        
        let module = PostViewController(viewModel: viewModel)
        
        navigationRootViewController?.pushViewController(module, animated: true)
        
    }
    
}

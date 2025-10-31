//
//  FeedCoordinator.swift
//  Navigation
//
//  Created by Artem Apokin on 25.08.2025.
//

import UIKit

class FeedCoordinator: FeedBaseCoordinator {

    


    var parentCoordinator: MainBaseCoordinator?
    lazy var rootViewController: UIViewController = UIViewController()
    
    func start() -> UIViewController {
        
        let viewModel = FeedViewModel()
        viewModel.onDetail = { [weak self] in
            
            //метод который вызывается при нажатии на кнопку (навигация через вьюмодель!)
            self?.showPostView()
        }
        
        let module = FeedViewController(viewModel: viewModel)
        
        rootViewController = UINavigationController(rootViewController: module)
        
        return rootViewController
        
        
    }
    
    
    func showPostView() {
        
        
        let viewModel = PostViewViewModel(sourceTitle: "координатор")
//        viewModel.onClose = { [weak self] in
//            self?.parentCoordinator?.moveTo(flow: .profile)
//        }
        
        let module = PostViewController(viewModel: viewModel)
        
        navigationRootViewController?.pushViewController(module, animated: true)
        
    }
    
}

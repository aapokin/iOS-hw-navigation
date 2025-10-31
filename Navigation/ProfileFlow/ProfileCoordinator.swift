//
//  ProfileFlowCoordinator.swift
//  Navigation
//
//  Created by Artem Apokin on 27.08.2025.
//
import UIKit

class ProfileCoordinator: ProfileBaseCoordinator {
    
    
    func showGalleryView() {
//        <#code#>
    }
    
    
    var parentCoordinator: MainBaseCoordinator?
    lazy var rootViewController: UIViewController = UIViewController()
    
    func start() -> UIViewController {
        
//        let viewModel = FeedViewModel()
//        viewModel.onDetail = { [weak self] in
//            
//            //метод который вызывается при нажатии на кнопку (навигация через вьюмодель!)
//            self?.showPostView()
//        }
        
#if DEBUG
        let userService = TestUserService()
#else
        let userService = CurrentUserService(user: User(
            login: "temko",
            fullName: "Artem Apokin",
            email: "test@email.com",
            status: "Статус какой-то там",
            avatar: UIImage(named: "profileImage")!)
        )
    
#endif
//
               let loginFactory = MyLoginFactory()
               let loginInspector = loginFactory.makeLoginInspector()
               
               let module: UIViewController = LogInViewController(userService: userService, loginDelegate: loginInspector)
        
     
        
        rootViewController = UINavigationController(rootViewController: module)
        
        return rootViewController
        
        
    }
  
    
    func showProfileView() {
  //      <#code#>
    }

    


    
    
}

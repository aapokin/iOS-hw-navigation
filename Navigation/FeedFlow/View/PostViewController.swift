//
//  PostViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 12.05.2025.
//

import UIKit

class PostViewController: UIViewController {
    
    weak var viewModel: PostViewViewModel? {
            willSet(newValue) {
                if let newValue = newValue {
                    updateTitle(with: newValue)
                }
            }
        }

        private func updateTitle(with viewModel: PostViewViewModel) {
            title = viewModel.title
            label.text = viewModel.title
        }
    
    
    lazy var label: UILabel = {
        let label = UILabel()
        label.text = "Hello, World!"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 36, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemOrange
        
        view.addSubview(label)
        viewSetup()
        
        print(self.title ?? "nil")
        
        // создаём кнопку в верхней строке рядом с заголовком
        let infoButton = UIBarButtonItem(title: "...", style: .plain, target: self, action: #selector(showInfo))
        navigationItem.rightBarButtonItem = infoButton
        
    }
    
    private func viewSetup() {
        
        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -20)
            
        ])
        
    }
    
    
    @objc func showInfo() {
        
        let infoViewViewModel = InfoViewViewModel()
        
        let infoViewController = InfoViewController(viewModel: infoViewViewModel)
        // ПОказываем модально инфо вью контроллер
        present(infoViewController, animated: true)
        
    }
  
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init (viewModel: PostViewViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
